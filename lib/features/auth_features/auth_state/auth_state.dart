// import 'package:freezed_annotation/freezed_annotation.dart';

// part 'auth_state.freezed.dart';

// @freezed
// abstract class AuthState with _$AuthState {
//   const factory AuthState({required AuthEvent authEvent, String? response}) = _AuthState;

//   const factory AuthState.timerUpdate({
//     required int secondsRemaining,
//     required bool enableResend,
//     @Default(AuthEvent.resendOtp) AuthEvent authEvent,
//   }) = TimerUpdateState;

//   const factory AuthState.loading({required AuthEvent authEvent}) = LoadingState;

//   const factory AuthState.error({required AuthEvent authEvent, required String message}) =
//       ErrorState;
// }

// enum AuthEvent { login, signUp, verifyOtp, resendOtp }

import 'package:freezed_annotation/freezed_annotation.dart';
part 'auth_state.freezed.dart';

@freezed
abstract class AuthState with _$AuthState {
  const factory AuthState({required AuthEvent authEvent, String? response,String?phone,String?countryCode}) = _AuthState;
}

enum AuthEvent { login, signUp, verifyOtp, resendOtp, updateProfile }
