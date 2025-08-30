import 'dart:async';
import 'package:malak/features/auth_features/auth_state/auth_state.dart';
import 'package:malak/features/auth_features/pages/signup_page/provider/sign_up_provider.dart';
import 'package:malak/core/service/auth_service.dart';
import 'package:malak/core/service/local_storage_service.dart';
import 'package:malak/features/home_features/profile/notifier/provider/get_profile.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
part 'auth_notifier.g.dart';

@riverpod
class AuthNotifier extends _$AuthNotifier {
  Timer? timer;
  int secondsRemaining = 60;
  bool enableResend = false;
  String? currentOtp;
  @override
  FutureOr<AuthState?> build() {
    return null;
  }

  Future<void> signUp() async {
    state = AsyncLoading();
    state = await AsyncValue.guard(() async {
      final signup = ref.watch(signupFormProvider);
      final signUpResult = await ref.watch(authServiceProvider).signUp(signup);
      ref.invalidate(localStorageServiceProvider);
      return AuthState(
        authEvent: AuthEvent.signUp,
        response: signUpResult,
        phone: signup.phone,
        countryCode: signup.country_code,
      );
    });
  }

  Future<void> updateProfile() async {
    state = const AsyncLoading();
    await Future.delayed(Duration(seconds: 1));
    state = await AsyncValue.guard(() async {
      final profileData = ref.watch(signupFormProvider);
      final updateResult = await ref
          .watch(authServiceProvider)
          .updateProfile(profileData);
      ref.invalidate(localStorageServiceProvider);
      return AuthState(
        authEvent: AuthEvent.updateProfile,
        response: updateResult,
      );
    });
  }

  Future<void> login(String countryCode, String phone) async {
    state = AsyncLoading();
    state = await AsyncValue.guard(() async {
      final loginResult = await ref
          .watch(authServiceProvider)
          .login(countryCode, phone);
      ref.invalidate(localStorageServiceProvider);
     
      return AuthState(authEvent: AuthEvent.login, response: loginResult);
    });
  }

  Future<void> verifyOtp(String countryCode, String phone, String otp) async {
    state = AsyncLoading();
    await Future.delayed(Duration(seconds: 1));
    state = await AsyncValue.guard(() async {
      final verifyResult = await ref
          .watch(authServiceProvider)
          .verifyOtp(countryCode, phone, otp);
      ref.invalidate(localStorageServiceProvider);
      ref.invalidate(getProfileProvider);
      // ref.read(getFcmTokenProvider);
   final token = ref.read(localStorageServiceProvider).getFcmToken();
      if (token != null) {
        await ref.watch(authServiceProvider).forFcmToken(token);
      }
      return AuthState(authEvent: AuthEvent.verifyOtp, response: verifyResult);
    });
  }

  Future<void> resendOtp(String countryCode, String phone) async {
    if (!enableResend) return;
    state = await AsyncValue.guard(() async {
      final resendResult = await ref
          .watch(authServiceProvider)
          .login(countryCode, phone);
      ref.invalidate(localStorageServiceProvider);
      startTimer();
      return AuthState(authEvent: AuthEvent.resendOtp, response: resendResult);
    });
  }

  void startTimer() {
    timer?.cancel();
    enableResend = false;
    secondsRemaining = 60;

    timer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (secondsRemaining > 0) {
        secondsRemaining--;
        // Force rebuild by invalidating self
        ref.invalidateSelf();
      } else {
        timer?.cancel();
        enableResend = true;
        ref.invalidateSelf();
      }
    });
  }

  Future<void> cancelTimer() async {
    timer?.cancel();
    enableResend = false;
    secondsRemaining = 0;
  }

  void updateOtp(String otp) {
    currentOtp = otp;
  }

  void clearOtp() {
    currentOtp = null;
  }

  void dispose() {
    timer?.cancel();
  }
}
