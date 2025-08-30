import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:malak/features/auth_features/pages/signup_page/provider/sign_up_provider.dart';
import 'package:malak/features/home_features/profile/model/get_profile.dart';
import 'package:malak/core/service/auth_service.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
part 'get_profile.g.dart';

@riverpod
FutureOr<GetProfile> getProfile(Ref ref) async {
  final profile = await ref.read(authServiceProvider).getProfile();
  ref.read(signupFormProvider.notifier).updateFormData(profile);
  return profile;
}
