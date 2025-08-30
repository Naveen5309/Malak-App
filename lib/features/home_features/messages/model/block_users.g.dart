// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'block_users.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

BlockedUsers _$BlockedUsersFromJson(Map<String, dynamic> json) => BlockedUsers(
  status: json['status'] as String?,
  data:
      (json['data'] as List<dynamic>?)
          ?.map((e) => Block.fromJson(e as Map<String, dynamic>))
          .toList(),
);

Map<String, dynamic> _$BlockedUsersToJson(BlockedUsers instance) =>
    <String, dynamic>{'status': instance.status, 'data': instance.data};

Block _$BlockFromJson(Map<String, dynamic> json) => Block(
  id: (json['id'] as num?)?.toInt(),
  userId: (json['user_id'] as num?)?.toInt(),
  blockedUserId: (json['blocked_user_id'] as num?)?.toInt(),
  blockedAt: json['blocked_at'] as String?,
  createdAt: json['created_at'] as String?,
  updatedAt: json['updated_at'] as String?,
  blockedUser:
      json['blocked_user'] == null
          ? null
          : BlockedUser.fromJson(json['blocked_user'] as Map<String, dynamic>),
);

Map<String, dynamic> _$BlockToJson(Block instance) => <String, dynamic>{
  'id': instance.id,
  'user_id': instance.userId,
  'blocked_user_id': instance.blockedUserId,
  'blocked_at': instance.blockedAt,
  'created_at': instance.createdAt,
  'updated_at': instance.updatedAt,
  'blocked_user': instance.blockedUser,
};

BlockedUser _$BlockedUserFromJson(Map<String, dynamic> json) => BlockedUser(
  id: (json['id'] as num?)?.toInt(),
  name: json['name'] as String?,
  email: json['email'],
  emailVerifiedAt: json['email_verified_at'],
  countryCode: (json['country_code'] as num?)?.toInt(),
  phone: json['phone'] as String?,
  otp: json['otp'],
  address: json['address'],
  city: json['city'],
  state: json['state'],
  zipCode: json['zip_code'] as String?,
  latitude: json['latitude'] as String?,
  longitude: json['longitude'] as String?,
  profilePicture: json['profile_picture'],
  fcmToken: json['fcm_token'] as String?,
  lastLoginAt: json['last_login_at'] as String?,
  isActive: (json['is_active'] as num?)?.toInt(),
  isDeleted: (json['is_deleted'] as num?)?.toInt(),
  isNotificationsEnabled: (json['is_notifications_enabled'] as num?)?.toInt(),
  contactImportEnabled: (json['contact_import_enabled'] as num?)?.toInt(),
  deletedAt: json['deleted_at'],
  createdAt: json['created_at'] as String?,
  updatedAt: json['updated_at'] as String?,
);

Map<String, dynamic> _$BlockedUserToJson(BlockedUser instance) =>
    <String, dynamic>{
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
      'last_login_at': instance.lastLoginAt,
      'is_active': instance.isActive,
      'is_deleted': instance.isDeleted,
      'is_notifications_enabled': instance.isNotificationsEnabled,
      'contact_import_enabled': instance.contactImportEnabled,
      'deleted_at': instance.deletedAt,
      'created_at': instance.createdAt,
      'updated_at': instance.updatedAt,
    };
