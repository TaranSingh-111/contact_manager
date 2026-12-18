import 'package:dio/dio.dart';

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

  Future<List<ContactModel>> getContacts({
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
    if (users is! List) {
      return const [];
    }

    return users.map((json) {
      return ContactModel.fromJson(Map<String, dynamic>.from(json as Map));
    }).toList();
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

class ContactException implements Exception {
  ContactException(this.message, {this.statusCode});

  final String message;
  final int? statusCode;

  @override
  String toString() => message;
}
