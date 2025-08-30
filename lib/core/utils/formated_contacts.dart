import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:malak/features/home_features/contacts/model/contact_user.dart';

class FormattedContactsNotifier extends StateNotifier<List<Map<String, dynamic>>> {
  FormattedContactsNotifier() : super([]);

  void formatContacts(List<ContactUser> contacts) {
    final formatted =
        contacts.map((contact) {
          final phone = contact.phone;
          final email = contact.email;
          final countryCode = phone.startsWith('+') ? phone.split(' ')[0] : '';

          return {
            'name': contact.name,
            'country_code': countryCode,
            'phone': phone,
            'email': email,
            if (contact.profile_picture != null) 'profile_picture': contact.profile_picture,
          };
        }).toList();

    state = formatted;
  }
}

final formattedContactsProvider =
    StateNotifierProvider<FormattedContactsNotifier, List<Map<String, dynamic>>>(
      (ref) => FormattedContactsNotifier(),
    );
