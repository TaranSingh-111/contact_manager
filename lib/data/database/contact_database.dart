import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';

part 'contact_database.g.dart';

@DriftDatabase(include: {'contact_schema.drift'})
class ContactDatabase extends _$ContactDatabase {
  ContactDatabase({QueryExecutor? executor})
    : super(executor ?? driftDatabase(name: 'contacts_db'));

  @override
  int get schemaVersion => 1;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onCreate: (migrator) async {
      await migrator.createAll();
    },
  );
}
