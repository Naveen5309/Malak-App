import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:malak/core/service/auth_service.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
part 'update_import_contacts.g.dart';

@riverpod
Future<String> updateImportedContactsStatus(Ref ref, int status) async {
  return await ref.read(authServiceProvider).updateContactsImportStatus(status);
}
