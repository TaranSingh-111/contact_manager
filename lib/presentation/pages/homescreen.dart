import 'package:contact_manager/presentation/widgets/sync_status_banner.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/entities/contact.dart';
import '../bloc/contact_bloc.dart';
import '../bloc/contact_event.dart';
import '../bloc/contact_state.dart';
import 'contact_details_page.dart';
import 'contact_form_screen.dart';

class Homescreen extends StatefulWidget {
  const Homescreen({super.key});

  @override
  State<Homescreen> createState() => _HomescreenState();
}

class _HomescreenState extends State<Homescreen> {
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
    context.read<ContactBloc>().add(const ContactEvent.loadContacts());
  }

  void _onScroll() {
    if (!_scrollController.hasClients) return;

    final maxScroll = _scrollController.position.maxScrollExtent;
    final currentScroll = _scrollController.position.pixels;

    if (currentScroll >= maxScroll - 200) {
      context.read<ContactBloc>().add(const ContactEvent.loadMoreContacts());
    }
  }

  Future<void> _onRefresh() async {
    context.read<ContactBloc>().add(const ContactEvent.refreshContacts());
  }

  void _openAddContactForm() {
    Navigator.of(
      context,
    ).push(MaterialPageRoute(builder: (_) => const ContactFormScreen()));
  }

  @override
  void dispose() {
    _scrollController
      ..removeListener(_onScroll)
      ..dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Contacts')),
      floatingActionButton: FloatingActionButton(
        onPressed: _openAddContactForm,
        child: const Icon(Icons.add),
      ),
      body: BlocBuilder<ContactBloc, ContactState>(
        builder: (context, state) {
          if (state.status == ContactLoadStatus.initial ||
              (state.status == ContactLoadStatus.loading &&
                  state.contacts.isEmpty)) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state.status == ContactLoadStatus.error &&
              state.contacts.isEmpty) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      state.errorMessage ?? 'Something went wrong',
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 12),
                    ElevatedButton(
                      onPressed: () {
                        context.read<ContactBloc>().add(
                          const ContactEvent.loadContacts(),
                        );
                      },
                      child: const Text('Retry'),
                    ),
                  ],
                ),
              ),
            );
          }

          if (state.contacts.isEmpty) {
            return RefreshIndicator(
              onRefresh: _onRefresh,
              child: ListView(
                children: const [
                  SizedBox(height: 200),
                  Center(child: Text('No contacts found')),
                ],
              ),
            );
          }

          final showBottomRow =
              state.paginationStatus == PaginationStatus.loadingMore ||
              state.paginationStatus == PaginationStatus.error;

          return Column(
            children: [
              SyncStatusBanner(
                pendingSyncCount: state.pendingSyncCount,
                isSyncing: state.isSyncing,
                onRetry: () {
                  context.read<ContactBloc>().add(const ContactEvent.refreshContacts());
                },
              ),

              Expanded(
                child: RefreshIndicator(
                  onRefresh: _onRefresh,
                  child: ListView.separated(
                    controller: _scrollController,
                    physics: const AlwaysScrollableScrollPhysics(),
                    itemCount: state.contacts.length + (showBottomRow ? 1 : 0),
                    separatorBuilder: (context, index) =>
                        const Divider(height: 1),
                    itemBuilder: (context, index) {
                      if (index >= state.contacts.length) {
                        if (state.paginationStatus == PaginationStatus.error) {
                          return Padding(
                            padding: const EdgeInsets.all(10),
                            child: Column(
                              children: [
                                Text(
                                  state.paginationErrorMessage ??
                                      'Failed to load more contacts',
                                  textAlign: TextAlign.center,
                                ),
                                TextButton(
                                  onPressed: () {
                                    context.read<ContactBloc>().add(
                                      const ContactEvent.loadMoreContacts(),
                                    );
                                  },
                                  child: const Text('Retry'),
                                ),
                              ],
                            ),
                          );
                        }

                        return const Padding(
                          padding: EdgeInsets.all(16),
                          child: Center(child: CircularProgressIndicator()),
                        );
                      }

                      final contact = state.contacts[index];
                      return _ContactTile(contact: contact);
                    },
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

class _ContactTile extends StatelessWidget {
  const _ContactTile({required this.contact});

  final Contact contact;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: CircleAvatar(child: const Icon(Icons.person)),
      title: Text('${contact.firstName} ${contact.lastName}'),
      subtitle: Text('${contact.email}\n${contact.phone}'),
      isThreeLine: true,
      onTap: () {
        Navigator.of(context).push(
          MaterialPageRoute(
            builder: (_) => ContactDetailsPage(contact: contact),
          ),
        );
      },
    );
  }
}
