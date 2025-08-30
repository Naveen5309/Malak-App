import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:malak/features/home_features/home_pages/view/home_page.dart';

class AddContactScreen extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(getPhoneContactProvider);

    return Scaffold(
      appBar: AppBar(title: Text('Contacts')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              onPressed: () {
                ref.read(getPhoneContactProvider.notifier).addNewContact();
              },
              child: Text('Add New Contact'),
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                ref.read(getPhoneContactProvider.notifier).pickContact();
              },
              child: Text('Load Contacts'),
            ),
            if (state is ContactsLoading) CircularProgressIndicator(),
            if (state is ContactsLoaded)
              Expanded(
                child: ListView.builder(
                  itemCount: state.contacts.length,
                  itemBuilder: (context, index) {
                    final contact = state.contacts[index];
                    return ListTile(
                      title: Text(contact.displayName),
                      subtitle: Text(
                        contact.phones.isNotEmpty ? contact.phones.first.number : 'No phone number',
                      ),
                    );
                  },
                ),
              ),
            if (state is ContactsPermissionDenied) Text('Permission denied to access contacts.'),
            if (state is ContactsError) Text(state.message),
          ],
        ),
      ),
    );
  }
}
