import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/entities/contact.dart';
import '../bloc/contact_bloc.dart';
import '../bloc/contact_event.dart';
import '../bloc/contact_state.dart';
import 'contact_form_screen.dart';

class ContactDetailsPage extends StatelessWidget {
  const ContactDetailsPage({super.key, required this.contact});

  final Contact contact;

  void _onEdit(BuildContext context, Contact currentContact) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => ContactFormScreen(contact: currentContact),
      ),
    );
  }

  Future<void> _onDelete(BuildContext context, Contact currentContact) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) =>
          AlertDialog(
            title: const Text('Delete Contact'),
            content: Text(
              'Are you sure you want to delete ${contact.firstName} ${contact
                  .lastName}?',
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.of(dialogContext).pop(false),
                child: const Text('Cancel'),
              ),
              TextButton(
                onPressed: () => Navigator.of(dialogContext).pop(true),
                child: const Text('Delete'),
              ),
            ],
          ),
    );

    if (confirmed == true && context.mounted) {
      context.read<ContactBloc>().add(
          ContactEvent.deleteContact(currentContact.id));
      Navigator.of(context).pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ContactBloc, ContactState>(
      builder: (context, state) {
        final currentContact = state.contacts.firstWhere(
              (c) => c.id == contact.id,
          orElse: () => contact,
        );

        return Scaffold(
          appBar: AppBar(
            title: Text('${contact.firstName} ${contact.lastName}'),
            actions: [
              IconButton(
                icon: const Icon(Icons.edit),
                onPressed: () => _onEdit(context, currentContact),
              ),
              IconButton(
                icon: const Icon(Icons.delete),
                onPressed: () => _onDelete(context, currentContact),
              ),
            ],
          ),
          body: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              const Center(
                child: CircleAvatar(
                  radius: 40,
                  child: Icon(Icons.person, size: 40),
                ),
              ),
              const SizedBox(height: 24),
              ListTile(
                leading: const Icon(Icons.person_outline),
                title: const Text('Name'),
                subtitle: Text('${currentContact.firstName} ${currentContact.lastName}'),
              ),
              ListTile(
                leading: const Icon(Icons.email_outlined),
                title: const Text('Email'),
                subtitle: Text(currentContact.email),
              ),
              ListTile(
                leading: const Icon(Icons.phone_outlined),
                title: const Text('Phone'),
                subtitle: Text(currentContact.phone),
              ),
            ],
          ),
        );
      },
    );
  }
}
