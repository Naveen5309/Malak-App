import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:malak/features/home_features/contacts/model/get_contacts.dart';
import 'package:malak/core/service/local_storage_service.dart';

final contactsNotifierProvider = StateNotifierProvider<ContactsNotifier, List<Datum>>((ref) {
  return ContactsNotifier(ref);
});

class ContactsNotifier extends StateNotifier<List<Datum>> {
  final Ref ref;
  List<Datum> _allContacts = [];

  ContactsNotifier(this.ref) : super([]) {
    loadContacts();
  }

  /// Load contacts from local storage
  void loadContacts() {
    _allContacts = ref.read(localStorageServiceProvider).getSavedContacts();
    state = _allContacts;
  }

  /// Filter contacts based on search query
  void searchContacts(String query) {
    if (query.isEmpty) {
      state = _allContacts;
    } else {
      final lowerQuery = query.toLowerCase();
      state =
          _allContacts.where((contact) {
            final name = contact.name?.toLowerCase();
            final phone = contact.phone?.toLowerCase();
            return name!.contains(lowerQuery) || phone!.contains(lowerQuery);
          }).toList();
    }
  }
}
