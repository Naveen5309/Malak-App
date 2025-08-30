import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:malak/features/home_features/contacts/model/get_contacts.dart';
import 'package:malak/features/home_features/contacts/notifier/provider/contact_notifier.dart';
import 'package:malak/core/service/auth_service.dart';
import 'package:malak/core/service/local_storage_service.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
part 'import_contact.g.dart';

@riverpod
Future<List<Datum>> updateImportedContacts(Ref ref, List<Map<String, dynamic>> contacts,) async {
  final data = await ref.read(authServiceProvider).updateImportContacts(contacts,);
  ref.invalidate(localStorageServiceProvider);
  ref.invalidate(contactsNotifierProvider);
  return data;
}
