// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sign_up_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_SignupForm _$SignupFormFromJson(Map<String, dynamic> json) => _SignupForm(
  name: json['name'] as String,
  email: json['email'] as String,
  country_code: json['country_code'] as String,
  phone: json['phone'] as String,
  address: json['address'] as String,
  city: json['city'] as String,
  state: json['state'] as String,
  profile_picture: json['profile_picture'] as String? ?? '',
  zip_code: json['zip_code'] as String? ?? '3455',
  latitude: json['latitude'] as String? ?? '0',
  longitude: json['longitude'] as String? ?? '0',
  fcm_token: json['fcm_token'] as String? ?? '90823409234sdfd8f79sd',
);

Map<String, dynamic> _$SignupFormToJson(_SignupForm instance) =>
    <String, dynamic>{
      'name': instance.name,
      'email': instance.email,
      'country_code': instance.country_code,
      'phone': instance.phone,
      'address': instance.address,
      'city': instance.city,
      'state': instance.state,
      'profile_picture': instance.profile_picture,
      'zip_code': instance.zip_code,
      'latitude': instance.latitude,
      'longitude': instance.longitude,
      'fcm_token': instance.fcm_token,
    };
