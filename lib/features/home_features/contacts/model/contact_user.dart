import 'package:freezed_annotation/freezed_annotation.dart';
part 'contact_user.freezed.dart';
part 'contact_user.g.dart';

@freezed
abstract class ContactUser with _$ContactUser {
  const factory ContactUser({
    required String name,
    @Default('1') String country_code,
    required String phone,
    @Default('') String email,
    String? profile_picture,
  }) = _ContactUser;

  factory ContactUser.fromJson(Map<String, dynamic> json) => _$ContactUserFromJson(json);
}
