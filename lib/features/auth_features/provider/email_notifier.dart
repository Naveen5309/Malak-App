import 'dart:async';
import 'package:malak/core/service/auth_service.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
part 'email_notifier.g.dart';

@riverpod
class EmailNotifier extends _$EmailNotifier {
  @override
  FutureOr<String?> build() {
    return null;
  }

  Future<void> isEmailChecked(String email) async {
    state = AsyncLoading();
    state = await AsyncValue.guard(() async {
      final signUpResult = await ref.watch(authServiceProvider).forEmailCheck(email);

      return signUpResult;
    });
  }
}
