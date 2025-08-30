import 'package:freezed_annotation/freezed_annotation.dart';
part 'sign_up_model.freezed.dart';
part 'sign_up_model.g.dart';

@freezed
abstract class SignupForm with _$SignupForm {
  const factory SignupForm({
    required String name,
    required String email,
    required String country_code,
    required String phone,
    required String address,
    required String city,
    required String state,
    @Default('') String profile_picture,
    @Default('3455') String zip_code,
    @Default('0') String latitude,
    @Default('0') String longitude,
    @Default('90823409234sdfd8f79sd') String fcm_token,
  }) = _SignupForm;

  factory SignupForm.empty() => const SignupForm(
    name: '',
    email: '',
    country_code: '',
    phone: '',
    address: '',
    city: '',
    state: '',
    profile_picture: '',
  );
  factory SignupForm.fromJson(Map<String, dynamic> json) => _$SignupFormFromJson(json);
}




// @freezed
// abstract class SignupUser with _$SignupUser {
//   @JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true, checked: true)
//   const factory SignupUser({
//     required int id,
//     required String name,
//     required String email,
//     required String countryCode,
//     required String phone,
//     required String address,
//     required String city,
//     required String state,
//     required String zipCode,
//     required String latitude,
//     required String longitude,
//     @ProfileImageConverter() String? profilePicture,
//     required String fcmToken,
//     required DateTime createdAt,
//     required DateTime updatedAt,
//   }) = _SignupUser;

//   factory SignupUser.fromJson(Map<String, dynamic> json) => _$SignupUserFromJson(json);
// }

// class ProfileImageConverter extends JsonConverter<String?, String?> {
//   const ProfileImageConverter();

//   @override
//   String? fromJson(String? json) {
//     if (json == null) return null;
//     if (json.contains(Common.baseUrl)) return json;
//     return "${Common.baseUrl}${json.trim()}";
//   }

//   @override
//   String? toJson(String? object) => object;
// }

// class Common {
//   static const String baseUrl = "https://malak.acublock.in/api/register";
// }
//  void _submitSignup() {
//     final user = SignupUser(
//       id: 0,
//       name: nameController.text.trim(),
//       email: emailController.text.trim(),
//       countryCode: selectCountry?.phoneCode ?? '',
//       phone: phoneController.text.trim(),
//       address: addressController.text.trim(),
//       city: selectedCity ?? '',
//       state: selectedState ?? '',
//       zipCode: zipCodeController.text.trim(),
//       latitude: '0', 
//       longitude: '0',
//       profilePicture: _image?.path ?? '',
//       fcmToken: 'your_fcm_token_here',
//       createdAt: DateTime.now(),
//       updatedAt: DateTime.now(),
//     );

//     print("User model: ${user.toJson()}");
   
//   }