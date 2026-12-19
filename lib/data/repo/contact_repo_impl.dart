
import 'package:contact_manager/data/data_source/contact_local_data_source.dart';
import 'package:contact_manager/data/data_source/contact_remote_data_source.dart';
import 'package:contact_manager/domain/entities/contact.dart';
import 'package:contact_manager/domain/repo/contact_repo.dart';

import '../models/contact_model.dart';

class ContactRepoImpl implements ContactRepo {
  final ContactRemoteDataSource _remoteDataSource;
  final ContactLocalDataSource _localDataSource;

  ContactRepoImpl(this._remoteDataSource, this._localDataSource);

  @override
  Stream<List<Contact>> watchContacts({required int limit, required int skip}) {
    return _localDataSource
        .watchContacts(limit: limit, skip: skip)
        .map((models) => models.map((m) => m.toEntity()).toList());
  }

  @override
  Future<List<Contact>> fetchContacts({required int limit, required int skip}) async {
    final models = await _localDataSource.getContacts(limit: limit, skip: skip);
    return models.map((model) => model.toEntity()).toList();
  }

  @override
  Future<void> syncContacts({required int limit, required int skip}) async{
    final page = await _remoteDataSource.getContacts(limit: limit, skip: skip);
    if (page.items.isNotEmpty) {
      await _localDataSource.upsertContacts(page.items);
    }
  }

  @override
  Future<Contact> addContact(Contact contact) async{
    final model = contact.toModel();
    await _remoteDataSource.addContact(model);
    final saved = await _localDataSource.insertContact(model);
    return saved.toEntity();
  }

  @override
  Future<void> deleteContact(int id) async{
    await _remoteDataSource.deleteContact(id);
    await _localDataSource.deleteContact(id);
  }



  @override
  Future<Contact> updateContact(Contact contact) async {
    final model = contact.toModel();
    await _remoteDataSource.updateContact(model);
    final updated = await _localDataSource.updateContact(model);
    return updated.toEntity();
  }



}