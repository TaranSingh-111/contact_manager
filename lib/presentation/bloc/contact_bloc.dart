import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/repo/contact_repo.dart';
import 'contact_event.dart';
import 'contact_state.dart';

class ContactBloc extends Bloc<ContactEvent, ContactState> {
  final ContactRepo _contactRepo;
  StreamSubscription<int>? _pendingCountSubscription;

  ContactBloc({required this._contactRepo}) : super(const ContactState()) {
    on<LoadContacts>(_onLoadContacts);
    on<LoadMoreContacts>(_onLoadMoreContacts);
    on<RefreshContacts>(_onRefreshContacts);
    on<PendingSyncCountChanged>(_onPendingSyncCountChanged);
    on<AddContact>(_onAddContacts);
    on<UpdateContact>(_onUpdateContact);
    on<DeleteContact>(_onDeleteContact);

    _pendingCountSubscription = _contactRepo
    .watchPendingSyncCount()
    .listen((count) => add(ContactEvent.pendingSyncCountChanged(count)));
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
      final localContacts = await _contactRepo.fetchContacts(
        limit: event.limit,
        skip: event.skip,
      );

      if (localContacts.isNotEmpty) {
        emit(
          state.copyWith(
            status: ContactLoadStatus.success,
            contacts: localContacts,
            limit: event.limit,
            skip: event.skip + localContacts.length,
            hasMore: localContacts.length >= event.limit,
            errorMessage: null,
          ),
        );
      }

      emit(state.copyWith(isSyncing: true));

      await _contactRepo.syncContacts(limit: event.limit, skip: event.skip);

      final syncedContacts = await _contactRepo.fetchContacts(
        limit: event.limit,
        skip: event.skip,
      );

      emit(
        state.copyWith(
          status: ContactLoadStatus.success,
          contacts: syncedContacts,
          limit: event.limit,
          skip: event.skip + syncedContacts.length,
          hasMore: syncedContacts.length >= event.limit,
          isSyncing: false,
          errorMessage: null,
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(
          status: state.contacts.isEmpty
              ? ContactLoadStatus.error
              : ContactLoadStatus.success,
          isSyncing: false,
          errorMessage: state.contacts.isEmpty ? e.toString() : null,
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
      //get next page from api to db
      await _contactRepo.syncContacts(limit: event.limit, skip: state.skip);

      //get from db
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
      //if api failed
      final cachedBatch = await _contactRepo.fetchContacts(
        limit: event.limit,
        skip: state.skip,
      );

      if (cachedBatch.isNotEmpty) {
        emit(
          state.copyWith(
            paginationStatus: PaginationStatus.idle,
            contacts: [...state.contacts, ...cachedBatch],
            limit: event.limit,
            skip: state.skip + cachedBatch.length,
            hasMore: cachedBatch.length >= event.limit,
            paginationErrorMessage: null,
          ),
        );
        return;
      }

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
    //keeping contacts visible while syncing
    emit(
      state.copyWith(
        isSyncing: true,
        errorMessage: null,
        paginationErrorMessage: null,
      ),
    );

    try {
      //from api at page 0
      await _contactRepo.syncContacts(limit: event.limit, skip: 0);

      //read from db at page 0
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
          isSyncing: false,
          errorMessage: null,
        ),
      );
    } catch (e) {
      //keep existing contacts on screen if offline/sync fails
      emit(
        state.copyWith(
          status: state.contacts.isEmpty
              ? ContactLoadStatus.error
              : ContactLoadStatus.success,
          isSyncing: false,
          errorMessage: state.contacts.isEmpty ? e.toString() : null,
        ),
      );
    }
  }

  Future<void> _onAddContacts(
    AddContact event,
    Emitter<ContactState> emit,
  ) async {
    emit(state.copyWith(isSyncing: true, errorMessage: null));

    try {
      final added = await _contactRepo.addContact(event.contact);

      emit(
        state.copyWith(
          status: ContactLoadStatus.success,
          contacts: [added, ...state.contacts],
          skip: state.skip + 1,
          isSyncing: false,
          errorMessage: null,
        ),
      );
    } catch (e) {
      emit(state.copyWith(isSyncing: false, errorMessage: e.toString()));
    }
  }

  Future<void> _onUpdateContact(
    UpdateContact event,
    Emitter<ContactState> emit,
  ) async {
    emit(state.copyWith(isSyncing: true, errorMessage: null));

    try {
      final updated = await _contactRepo.updateContact(event.contact);

      final updatedList = state.contacts
          .map((c) => c.id == updated.id ? updated : c)
          .toList();

      emit(
        state.copyWith(
          status: ContactLoadStatus.success,
          contacts: updatedList,
          isSyncing: false,
          errorMessage: null,
        ),
      );
    } catch (e) {
      emit(state.copyWith(isSyncing: false, errorMessage: e.toString()));
    }
  }

  Future<void> _onDeleteContact(
    DeleteContact event,
    Emitter<ContactState> emit,
  ) async {
    emit(state.copyWith(isSyncing: true, errorMessage: null));

    try {
      await _contactRepo.deleteContact(event.id);

      final updatedList =
      state.contacts.where((c) => c.id != event.id).toList();
      final updatedSkip =
      updatedList.length < state.contacts.length && state.skip > 0
          ? state.skip - 1
          : state.skip;

      emit(
        state.copyWith(
          status: ContactLoadStatus.success,
          contacts: updatedList,
          skip: updatedSkip,
          isSyncing: false,
          errorMessage: null,
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(
          isSyncing: false,
          errorMessage: e.toString(),
        ),
      );
    }
  }

  void _onPendingSyncCountChanged(PendingSyncCountChanged event, Emitter<ContactState> emit)  {
    emit(state.copyWith(pendingSyncCount: event.count));
  }

  @override
  Future<void> close() {
    _pendingCountSubscription?.cancel();
    return super.close();
  }
}
