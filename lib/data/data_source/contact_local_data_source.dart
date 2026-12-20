
import 'package:contact_manager/core/exceptions/contact_exception.dart';
import 'package:contact_manager/data/database/contact_database.dart';
import 'package:contact_manager/data/models/contact_model.dart';
import 'package:drift/drift.dart';
import 'package:drift/native.dart';

class ContactLocalDataSource {
  final ContactDatabase _database;

  ContactLocalDataSource(this._database);

  Stream<List<ContactModel>> watchContacts({
    required int limit,
    required int skip,
  }) {
    final query = _database.select(_database.contacts)
      ..orderBy([(t) => OrderingTerm.asc(t.id)])
      ..limit(limit, offset: skip);

    return query.watch().map((rows) => rows.map(_toModel).toList());
  }

  Stream<int> watchPendingSyncCount() {
    final countExp = _database.contacts.id.count();
    final query = _database.selectOnly(_database.contacts)
      ..addColumns([countExp])
      ..where(_database.contacts.isSynced.equals(0));

    return query.watchSingle().map((row) => row.read(countExp) ?? 0);
  }

  Future<List<ContactModel>> getContacts({
    required int limit,
    required int skip,
  }) => _guard(() async {
    final rows =
        await (_database.select(_database.contacts)
              ..orderBy([(t) => OrderingTerm.asc(t.id)])
              ..limit(limit, offset: skip))
            .get();

    return rows.map(_toModel).toList();
  });

  Future<List<ContactModel>> getUnsyncedContacts() => _guard(() async {
    final rows = await (_database.select(
      _database.contacts,
    )..where((t) => t.isSynced.equals(0))).get();
    return rows.map(_toModel).toList();
  });

  Future<void> markAsSynced(int id) => _guard(() async {
    await (_database.update(_database.contacts)..where((t) => t.id.equals(id)))
        .write(const ContactsCompanion(isSynced: Value(1)));
  });

  Future<void> upsertContacts(List<ContactModel> contacts) => _guard(() async {
    await _database.batch((batch) {
      for (final contact in contacts) {
        batch.insert(
          _database.contacts,
          _toCompanion(contact, isSynced: true),
          onConflict: DoUpdate(
            (Contacts old) => _toCompanion(contact, isSynced: true),
            where: (Contacts old) => old.isSynced.equals(1),
          ),
        );
      }
    });
  });

  Future<ContactModel> insertContact(
    ContactModel contact, {
    bool isSynced = true,
  }) => _guard(() async {
    final row = await _database
        .into(_database.contacts)
        .insertReturning(_toCompanion(contact, isSynced: isSynced));
    return _toModel(row);
  });

  Future<ContactModel> updateContact(
    ContactModel contact, {
    bool isSynced = true,
  }) => _guard(() async {
    final updatedRows =
        await (_database.update(_database.contacts)
              ..where((t) => t.id.equals(contact.id)))
            .writeReturning(_toCompanion(contact, isSynced: isSynced));

    if (updatedRows.isEmpty) {
      throw ContactException('Contact not found.');
    }
    return _toModel(updatedRows.first);
  });

  Future<void> deleteContact(int id) => _guard(() async {
    await (_database.delete(
      _database.contacts,
    )..where((t) => t.id.equals(id))).go();
  });

  ContactsCompanion _toCompanion(ContactModel contact, {bool isSynced = true}) {
    return ContactsCompanion(
      id: contact.id > 0 ? Value(contact.id) : const Value.absent(),
      firstName: Value(contact.firstName),
      lastName: Value(contact.lastName),
      email: Value(contact.email),
      phone: Value(contact.phone),
      isSynced: Value(isSynced ? 1 : 0),
      updatedAt: Value(DateTime.now().millisecondsSinceEpoch),
    );
  }

  ContactModel _toModel(ContactRow row) {
    return ContactModel(
      id: row.id,
      firstName: row.firstName ?? '',
      lastName: row.lastName ?? '',
      email: row.email ?? '',
      phone: row.phone ?? '',
    );
  }

  Future<T> _guard<T>(Future<T> Function() call) async {
    try {
      return await call();
    } on ContactException {
      rethrow;
    } on SqliteException catch (e) {
      throw ContactException(_mapSqliteError(e));
    } on DriftWrappedException catch (e) {
      final cause = e.cause;
      if (cause is SqliteException) {
        throw ContactException(_mapSqliteError(cause));
      }
      throw ContactException(
        'A local database error occured. Please try again',
      );
    } catch (e) {
      throw ContactException('Failed to access local storage: $e');
    }
  }

  String _mapSqliteError(SqliteException e) {
    switch (e.extendedResultCode) {
      case 2067: // SQLITE_CONSTRAINT_UNIQUE
      case 1555: // SQLITE_CONSTRAINT_PRIMARYKEY
        return 'This contact already exists.';
      case 1299: // SQLITE_CONSTRAINT_NOTNULL
        return 'Required contact information is missing.';
      case 8: // SQLITE_READONLY
        return 'Local storage is read-only.';
      case 13: // SQLITE_FULL
        return 'Device storage is full.';
      default:
        return 'A local database error occurred. Please try again.';
    }
  }
}
