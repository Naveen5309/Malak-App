// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'contact_user.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ContactUser _$ContactUserFromJson(Map<String, dynamic> json) => _ContactUser(
  name: json['name'] as String,
  country_code: json['country_code'] as String? ?? '1',
  phone: json['phone'] as String,
  email: json['email'] as String? ?? '',
  profile_picture: json['profile_picture'] as String?,
);

Map<String, dynamic> _$ContactUserToJson(_ContactUser instance) =>
    <String, dynamic>{
      'name': instance.name,
      'country_code': instance.country_code,
      'phone': instance.phone,
      'email': instance.email,
      'profile_picture': instance.profile_picture,
    };
