import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/entities/contact.dart';

part 'contact_state.freezed.dart';

enum ContactLoadStatus { initial, loading, success, error }

enum PaginationStatus { idle, loadingMore, error }

@freezed
abstract class ContactState with _$ContactState {
  const factory ContactState({
    @Default(ContactLoadStatus.initial) ContactLoadStatus status,
    @Default(PaginationStatus.idle) PaginationStatus paginationStatus,
    @Default([]) List<Contact> contacts,
    @Default(30) int limit,
    @Default(0) int skip,
    @Default(true) bool hasMore,
    @Default(false) bool isSyncing,
    @Default(0) int pendingSyncCount,
    String? errorMessage,
    String? paginationErrorMessage,
  }) = _ContactState;
}