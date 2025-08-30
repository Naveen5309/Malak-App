// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_profile.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GetProfile _$GetProfileFromJson(Map<String, dynamic> json) => GetProfile(
  status: json['status'] as String?,
  data:
      json['data'] == null
          ? null
          : Data.fromJson(json['data'] as Map<String, dynamic>),
);

Map<String, dynamic> _$GetProfileToJson(GetProfile instance) =>
    <String, dynamic>{'status': instance.status, 'data': instance.data};

Data _$DataFromJson(Map<String, dynamic> json) => Data(
  id: (json['id'] as num?)?.toInt(),
  name: json['name'] as String?,
  email: json['email'] as String?,
  emailVerifiedAt: json['email_verified_at'],
  countryCode: (json['country_code'] as num?)?.toInt(),
  phone: json['phone'] as String?,
  otp: json['otp'],
  address: json['address'] as String?,
  city: json['city'] as String?,
  state: json['state'] as String?,
  zipCode: json['zip_code'] as String?,
  latitude: json['latitude'] as String?,
  longitude: json['longitude'] as String?,
  profilePicture: json['profile_picture'] as String?,
  fcmToken: json['fcm_token'] as String?,
  lastLoginAt:
      json['last_login_at'] == null
          ? null
          : DateTime.parse(json['last_login_at'] as String),
  isActive: (json['is_active'] as num?)?.toInt(),
  isDeleted: (json['is_deleted'] as num?)?.toInt(),
  isNotificationsEnabled: (json['is_notifications_enabled'] as num?)?.toInt(),
  contactImportEnabled: (json['contact_import_enabled'] as num?)?.toInt(),
  deletedAt: json['deleted_at'],
  createdAt:
      json['created_at'] == null
          ? null
          : DateTime.parse(json['created_at'] as String),
  updatedAt:
      json['updated_at'] == null
          ? null
          : DateTime.parse(json['updated_at'] as String),
);

Map<String, dynamic> _$DataToJson(Data instance) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'email': instance.email,
  'email_verified_at': instance.emailVerifiedAt,
  'country_code': instance.countryCode,
  'phone': instance.phone,
  'otp': instance.otp,
  'address': instance.address,
  'city': instance.city,
  'state': instance.state,
  'zip_code': instance.zipCode,
  'latitude': instance.latitude,
  'longitude': instance.longitude,
  'profile_picture': instance.profilePicture,
  'fcm_token': instance.fcmToken,
  'last_login_at': instance.lastLoginAt?.toIso8601String(),
  'is_active': instance.isActive,
  'is_deleted': instance.isDeleted,
  'is_notifications_enabled': instance.isNotificationsEnabled,
  'contact_import_enabled': instance.contactImportEnabled,
  'deleted_at': instance.deletedAt,
  'created_at': instance.createdAt?.toIso8601String(),
  'updated_at': instance.updatedAt?.toIso8601String(),
};
