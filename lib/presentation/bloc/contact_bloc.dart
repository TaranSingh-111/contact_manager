import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/repo/contact_repo.dart';
import 'contact_event.dart';
import 'contact_state.dart';

class ContactBloc extends Bloc<ContactEvent, ContactState> {
  final ContactRepo _contactRepo;

  ContactBloc({required this._contactRepo}) : super(const ContactState()) {
    on<LoadContacts>(_onLoadContacts);
    on<LoadMoreContacts>(_onLoadMoreContacts);
    on<RefreshContacts>(_onRefreshContacts);
  }

  Future<void> _onLoadContacts(
    LoadContacts event,
    Emitter<ContactState> emit,
  ) async {
    emit(
      state.copyWith(
        status: ContactLoadStatus.loading,
        errorMessage: null,
        paginationErrorMessage: null,
      ),
    );

    try {
      final fetched = await _contactRepo.fetchContacts(
        limit: event.limit,
        skip: event.skip,
      );

      emit(
        state.copyWith(
          status: ContactLoadStatus.success,
          contacts: fetched,
          limit: event.limit,
          skip: event.skip + fetched.length,
          hasMore: fetched.length >= event.limit,
          errorMessage: null,
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(
          status: ContactLoadStatus.error,
          errorMessage: e.toString(),
        ),
      );
    }
  }

  Future<void> _onLoadMoreContacts(
    LoadMoreContacts event,
    Emitter<ContactState> emit,
  ) async {
    if (!state.hasMore ||
        state.paginationStatus == PaginationStatus.loadingMore) {
      return;
    }

    emit(
      state.copyWith(
        paginationStatus: PaginationStatus.loadingMore,
        paginationErrorMessage: null,
      ),
    );

    try {
      final nextBatch = await _contactRepo.fetchContacts(
        limit: event.limit,
        skip: state.skip,
      );

      emit(
        state.copyWith(
          paginationStatus: PaginationStatus.idle,
          contacts: [...state.contacts, ...nextBatch],
          limit: event.limit,
          skip: state.skip + nextBatch.length,
          hasMore: nextBatch.length >= event.limit,
          paginationErrorMessage: null,
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(
          paginationStatus: PaginationStatus.error,
          paginationErrorMessage: e.toString(),
        ),
      );
    }
  }

  Future<void> _onRefreshContacts(
    RefreshContacts event,
    Emitter<ContactState> emit,
  ) async {
    emit(
      state.copyWith(
        status: ContactLoadStatus.loading,
        errorMessage: null,
        paginationErrorMessage: null,
      ),
    );

    try {
      final refreshed = await _contactRepo.fetchContacts(
        limit: event.limit,
        skip: 0,
      );

      emit(
        state.copyWith(
          status: ContactLoadStatus.success,
          contacts: refreshed,
          limit: event.limit,
          skip: refreshed.length,
          hasMore: refreshed.length >= event.limit,
          errorMessage: null,
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(
          status: ContactLoadStatus.error,
          errorMessage: e.toString(),
        ),
      );
    }
  }
}
