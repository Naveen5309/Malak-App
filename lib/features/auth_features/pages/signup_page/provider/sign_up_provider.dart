import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:malak/features/auth_features/model/sign_up_model.dart';
import 'package:malak/features/auth_features/pages/signup_page/notifier/sign_up_notifier.dart';

final signupFormProvider = NotifierProvider<SignupFormNotifier, SignupForm>(() {
  return SignupFormNotifier();
});
