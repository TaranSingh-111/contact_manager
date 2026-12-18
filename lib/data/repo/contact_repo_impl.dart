
import 'package:contact_manager/data/data_source/contact_remote_data_source.dart';
import 'package:contact_manager/domain/entities/contact.dart';
import 'package:contact_manager/domain/repo/contact_repo.dart';

import '../models/contact_model.dart';

class ContactRepoImpl implements ContactRepo {
  final ContactRemoteDataSource _remoteDataSource;

  ContactRepoImpl(this._remoteDataSource);

  @override
  Future<List<Contact>> fetchContacts({required int limit, required int skip}) async {
    final models = await _remoteDataSource.getContacts(limit: limit, skip: skip);

    return models.map((model) => model.toEntity()).toList();
  }

}