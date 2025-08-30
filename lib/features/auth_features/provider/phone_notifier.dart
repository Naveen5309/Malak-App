import 'dart:async';
import 'package:malak/core/service/auth_service.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
part 'phone_notifier.g.dart';

@riverpod
class PhoneNotifier extends _$PhoneNotifier {
  @override
  FutureOr<String?> build() {
    return null;
  }

  Future<void> isPhoneCheck(String countryCode, String phone) async {
    state = AsyncLoading();
    state = await AsyncValue.guard(() async {
      final result = await ref.watch(authServiceProvider).forPhoneCheck(countryCode, phone);

      return result;
    });
  }
}
