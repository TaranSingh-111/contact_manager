import 'package:freezed_annotation/freezed_annotation.dart';

part 'contact_event.freezed.dart';

@freezed
sealed class ContactEvent with _$ContactEvent {
  const factory ContactEvent.loadContacts({
    @Default(30) int limit,
    @Default(0) int skip,
  }) = LoadContacts;

  const factory ContactEvent.loadMoreContacts({
    @Default(30) int limit,
  }) = LoadMoreContacts;

  const factory ContactEvent.refreshContacts({
    @Default(30) int limit,
  }) = RefreshContacts;
}