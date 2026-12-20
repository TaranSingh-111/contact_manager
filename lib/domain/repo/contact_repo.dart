import '../entities/contact.dart';

abstract class ContactRepo {
  Stream<List<Contact>> watchContacts({
    required int limit,
    required int skip,
  });

  Stream<int> watchPendingSyncCount();

  Future<List<Contact>> fetchContacts({
    required int limit,
    required int skip,
  });

  Future<void> syncContacts({
    required int limit,
    required int skip,
  });

  Future<Contact> addContact(Contact contact);

  Future<Contact> updateContact(Contact contact);

  Future<void> deleteContact(int id);
}