import 'dart:async';
import 'dart:convert';
import 'package:malak/core/utils/formated_contacts.dart';
import 'package:malak/features/home_features/contacts/model/contact_user.dart';
import 'package:malak/features/home_features/contacts/notifier/provider/contact_notifier.dart';
import 'package:malak/features/home_features/contacts/notifier/provider/import_contact.dart';
import 'package:malak/features/home_features/contacts/notifier/provider/update_import_contacts.dart';
import 'package:malak/features/home_features/contacts/state/contact_state.dart';
import 'package:malak/features/home_features/home_pages/view/bottombar.dart';
import 'package:malak/features/home_features/home_pages/view/home_page.dart';
import 'package:phone_numbers_parser/phone_numbers_parser.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
part 'contact_notifier.g.dart';

@riverpod
class HomeNotifier extends _$HomeNotifier {
  @override
  FutureOr<HomeState?> build() {
    return null;
  }
  Future<void> fetchContact() async {
    state = const AsyncLoading();
    await Future.delayed(Duration(seconds: 1));
    await ref.read(getPhoneContactProvider.notifier).pickContact();
    final contactsState = ref.read(getPhoneContactProvider);
    if (contactsState is ContactsLoaded) {
      final contacts = contactsState.contacts;
      ref.read(
        updateImportedContactsStatusProvider(contacts.isNotEmpty ? 1 : 0),
      );
      final contactUsers =
          contacts.map((contact) {
            final phone =
                contact.phones.isNotEmpty ? contact.phones.first.number : '';
            final email =
                contact.emails.isNotEmpty ? contact.emails.first.address : '';
            String countryCode = '+1';
            String nationalNumber = phone;
            try {
              PhoneNumber parsed;
              if (phone.trim().startsWith('+')) {
                parsed = PhoneNumber.parse(phone);
              } else {
                parsed = PhoneNumber.parse(
                  phone,
                  destinationCountry: IsoCode.US,
                );
              }
              countryCode = '+${parsed.countryCode}';
              nationalNumber = parsed.nsn;
            } catch (e) {
              print('Failed to parse number: $phone');
              countryCode = '+1';
              nationalNumber = phone.replaceAll(RegExp(r'\D'), '');
            }
            return ContactUser(
              name: contact.displayName,
              country_code: countryCode,
              phone: nationalNumber,
              email: email,
              profile_picture: null,
            );
          }).toList();
      ref.read(formattedContactsProvider.notifier).formatContacts(contactUsers);
      final formattedForApi = contactUsers.map((e) => e.toJson()).toList();
      final invalidContacts = <Map<String, dynamic>>[];
      for (var i = 0; i < formattedForApi.length; i++) {
        final contact = formattedForApi[i];
        if (contact['phone'] == null ||
            contact['phone'].toString().trim().isEmpty) {
          print(
            "❌ Contact at index $i has missing phone: ${jsonEncode(contact)}",
          );
          invalidContacts.add(contact);
        }
      }
      if (invalidContacts.isNotEmpty) {
        // Fluttertoast.showToast(
        //   msg: "Skipped ${invalidContacts.length} contact(s) due to missing phone.",
        //   backgroundColor: Colors.orange,
        // );
      }
      final validContacts =
          formattedForApi
              .where(
                (e) =>
                    e['phone'] != null &&
                    e['phone'].toString().trim().isNotEmpty,
              )
              .toList();
      // final importedContacts = await ref.read(updateImportedContactsProvider(validContacts));
      const int chunkSize = 50;
      int totalImported = 0;

      for (int i = 0; i < validContacts.length; i += chunkSize) {
        final end =
            (i + chunkSize < validContacts.length)
                ? i + chunkSize
                : validContacts.length;
        final chunk = validContacts.sublist(i, end);
        final importedContacts = await ref.read(
          updateImportedContactsProvider(chunk),
        );
        totalImported += importedContacts.value?.length ?? 0;
        print(
          "✅ Imported ${importedContacts.value?.length ?? 0} contacts in batch ${i ~/ chunkSize + 1}",
        );
      }
      print("✅ Imported ${totalImported} contacts.");
      print("✅ Imported ${invalidContacts} contacts.");
      print("Imported ${totalImported} contacts.");
      await ref.read(selectedIndexProvider.notifier).update((_) => 1);
      await ref.read(hasImportedContactsProvider.notifier).markAsImported();
      ref.watch(contactsNotifierProvider);
      await Future.delayed(Duration(seconds: 2));
    }
  }
}
