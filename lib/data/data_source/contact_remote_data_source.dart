import 'package:dio/dio.dart';

import '../../core/exceptions/contact_exception.dart';
import '../models/contact_model.dart';

class ContactRemoteDataSource {
  final Dio _dio;

  ContactRemoteDataSource({Dio? dio})
    : _dio =
          dio ??
          Dio(
            BaseOptions(
              baseUrl: 'https://dummyjson.com',
              connectTimeout: const Duration(seconds: 10),
              receiveTimeout: const Duration(seconds: 10),
            ),
          );

  static const _selectFields = 'firstName,lastName,email,phone';

  Future<({List<ContactModel> items, int total, int skip, int limit})> getContacts({
    required int limit,
    required int skip,
  }) => _guard(() async {
    final res = await _dio.get(
      '/users',
      queryParameters: {'limit': limit, 'skip': skip, 'select': _selectFields},
    );

    final data = res.data;
    if (data == null) {
      throw const FormatException('Empty Response Body');
    }

    final users = data['users'];
    final items = users is! List
        ? const <ContactModel>[]
        : users
              .whereType()
              .map(
                (json) => ContactModel.fromJson(
                  Map<String, dynamic>.from(json as Map),
                ),
              )
              .toList();

    final total = data['total'] is int ? data['total'] as int : items.length;
    final responseSkip = data['skip'] is int ? data['skip'] as int : skip;
    final responseLimit = data['limit'] is int ? data['limit'] as int : limit;

    return (
    items: items,
    total: total,
    skip: responseSkip,
    limit: responseLimit,
    );
  });

  Future<ContactModel> addContact(ContactModel contact) => _guard(() async {
    final res = await _dio.post(
    '/users/add',
    data: {
      'firstName': contact.firstName,
      'lastName': contact.lastName,
      'email': contact.email,
      'phone': contact.phone,
    },
    );

    final data = res.data;
    if (data == null) {
      throw const FormatException('Empty Response Body');
    }

    return ContactModel.fromJson(data);
  });

  Future<ContactModel> updateContact(ContactModel contact) => _guard(() async {
    final res = await _dio.put(
    '/users/${contact.id}',
    data: {
      'firstName': contact.firstName,
      'lastName': contact.lastName,
      'email': contact.email,
      'phone': contact.phone,
    },
    );

    final data = res.data;
    if (data == null) {
      throw const FormatException('Empty Response Body');
    }

    return ContactModel.fromJson(data);
  });

  Future<void> deleteContact(int id) => _guard(() async {
    await _dio.delete('/users/$id');
  });

  Future<T> _guard<T>(Future<T> Function() call) async {
    try {
      return await call();
    } on DioException catch (e) {
      final data = e.response?.data;
      String? message;

      if (data is Map) {
        message = data['message']?.toString() ?? data['error']?.toString();
      } else if (data is String && data.isNotEmpty) {
        message = data;
      }

      if (message == null || message.isEmpty) {
        if (e.response?.statusCode == 403) {
          message = 'You do not have the permission to perform this action';
        } else if (e.response == null) {
          message = 'Unable to connect to the server';
        } else {
          message = 'Something went wrong. Please try again.';
        }
      }
      throw ContactException(message, statusCode: e.response?.statusCode);
    }
  }
}
