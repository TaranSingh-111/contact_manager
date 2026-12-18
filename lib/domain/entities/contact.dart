import 'package:freezed_annotation/freezed_annotation.dart';

part 'contact.freezed.dart';

@freezed
abstract class Contact with _$Contact {
  const factory Contact({
    required int id,
    required String firstName,
    required String lastName,
    required String email,
    required String phone,
  }) = _Contact;
}
