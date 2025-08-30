import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:malak/core/service/auth_service.dart';
import 'package:malak/features/home_features/profile/notifier/provider/get_profile.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
  part 'update_notification.g.dart';
@riverpod
Future<String> updateNotification(Ref ref, int status) async {
  final notificatoion=await ref.read(authServiceProvider).updateNotification(status);
  ref.invalidate(getProfileProvider);
  return  notificatoion;
}
