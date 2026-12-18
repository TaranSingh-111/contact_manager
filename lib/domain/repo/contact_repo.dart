import '../entities/contact.dart';

abstract class ContactRepo {
  Future <List<Contact>> fetchContacts({
    required int limit,
    required int skip
  });
}