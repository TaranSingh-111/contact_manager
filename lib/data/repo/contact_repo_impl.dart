
import 'package:contact_manager/data/data_source/contact_local_data_source.dart';
import 'package:contact_manager/data/data_source/contact_remote_data_source.dart';
import 'package:contact_manager/domain/entities/contact.dart';
import 'package:contact_manager/domain/repo/contact_repo.dart';
import 'package:flutter/cupertino.dart';

import '../../core/background/contact_sync_worker.dart';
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
  Stream<int> watchPendingSyncCount() {
    return _localDataSource.watchPendingSyncCount();
  }

  @override
  Future<List<Contact>> fetchContacts({required int limit, required int skip}) async {
    final models = await _localDataSource.getContacts(limit: limit, skip: skip);
    return models.map((model) => model.toEntity()).toList();
  }

  @override
  Future<void> syncContacts({required int limit, required int skip}) async{
    final pending = await _localDataSource.getUnsyncedContacts();
    debugPrint('[SYNC] Pushing ${pending.length} pending contacts');

    for (final contact in pending){
      try{
        if(contact.id <= 0 || contact.id > 208){
          await _remoteDataSource.addContact(contact);
        }else{
          _remoteDataSource.updateContact(contact);
        }
        await _localDataSource.markAsSynced(contact.id);
        debugPrint('[SYNC] Synced contact id=${contact.id}');
      }catch (e, st) {
        debugPrint('[SYNC] Failed to push contact id=${contact.id}: $e\n$st');
      }
    }
    final page = await _remoteDataSource.getContacts(limit: limit, skip: skip);
    if (page.items.isNotEmpty) {
      await _localDataSource.upsertContacts(page.items);
    }
    debugPrint('[SYNC] Pulled ${page.items.length} contacts (skip=$skip)');
  }

  @override
  Future<Contact> addContact(Contact contact) async{
    final model = contact.toModel();
    // Write locally first with isSynced: false so UI & banner update immediately offline
    final saved = await _localDataSource.insertContact(model, isSynced: false);

    try {
      await _remoteDataSource.addContact(saved);
      await _localDataSource.markAsSynced(saved.id);
    } catch (e) {
      debugPrint('[REPO] addContact offline/failed, queueing sync: $e');
      await scheduleOneOffContactSync();
    }

    return saved.toEntity();
  }


  @override
  Future<void> deleteContact(int id) async{
    await _localDataSource.deleteContact(id);

    try {
      await _remoteDataSource.deleteContact(id);
    } catch (e) {
      debugPrint('[REPO] deleteContact offline/failed, queueing sync: $e');
      await scheduleOneOffContactSync();
    }
  }

  @override
  Future<Contact> updateContact(Contact contact) async {
    final model = contact.toModel();
    // Write locally first with isSynced: false so offline edits aren't lost
    final updated = await _localDataSource.updateContact(model, isSynced: false);

    try {
      if (updated.id <= 0 || updated.id > 208) {
        await _remoteDataSource.addContact(updated);
      } else {
        await _remoteDataSource.updateContact(updated);
      }
      await _localDataSource.markAsSynced(updated.id);
    } catch (e) {
      debugPrint('[REPO] updateContact offline/failed, queueing sync: $e');
      await scheduleOneOffContactSync();
    }

    return updated.toEntity();
  }
}