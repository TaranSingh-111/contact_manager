
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/entities/contact.dart';

part 'contact_model.freezed.dart';

part 'contact_model.g.dart';

@freezed
abstract class ContactModel with _$ContactModel {
  const factory ContactModel({
    required int id,
    @Default('') String firstName,
    @Default('') String lastName,
    @Default('') String email,
    @Default('') String phone,
  }) = _ContactModel;

  factory ContactModel.fromJson(Map<String, dynamic> json) =>
      _$ContactModelFromJson(json);
}

extension ContactModelMapper on ContactModel {
  Contact toEntity() {
    return Contact(
      id: id,
      firstName: firstName,
      lastName: lastName,
      email: email,
      phone: phone,
    );
  }
}

extension ContactEntityMapper on Contact {
  ContactModel toModel() {
    return ContactModel(
      id: id,
      firstName: firstName,
      lastName: lastName,
      email: email,
      phone: phone
    );
  }
}
