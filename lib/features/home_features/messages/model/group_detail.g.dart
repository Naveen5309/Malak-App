// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'group_detail.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GroupDetail _$GroupDetailFromJson(Map<String, dynamic> json) => GroupDetail(
  group:
      json['group'] == null
          ? null
          : Group.fromJson(json['group'] as Map<String, dynamic>),
);

Map<String, dynamic> _$GroupDetailToJson(GroupDetail instance) =>
    <String, dynamic>{'group': instance.group};

Group _$GroupFromJson(Map<String, dynamic> json) => Group(
  id: (json['id'] as num?)?.toInt(),
  uniqueId: json['unique_id'] as String?,
  name: json['name'] as String?,
  description: json['description'],
  createdBy: (json['created_by'] as num?)?.toInt(),
  memberCount: (json['member_count'] as num?)?.toInt(),
  isActive: (json['is_active'] as num?)?.toInt(),
  isDeleted: (json['is_deleted'] as num?)?.toInt(),
  deletedAt: json['deleted_at'],
  profilePicture: json['profile_picture'],
  groupType: (json['group_type'] as num?)?.toInt(),
  createdAt:
      json['created_at'] == null
          ? null
          : DateTime.parse(json['created_at'] as String),
  updatedAt:
      json['updated_at'] == null
          ? null
          : DateTime.parse(json['updated_at'] as String),
  members:
      (json['members'] as List<dynamic>?)
          ?.map((e) => Member.fromJson(e as Map<String, dynamic>))
          .toList(),
);

Map<String, dynamic> _$GroupToJson(Group instance) => <String, dynamic>{
  'id': instance.id,
  'unique_id': instance.uniqueId,
  'name': instance.name,
  'description': instance.description,
  'created_by': instance.createdBy,
  'member_count': instance.memberCount,
  'is_active': instance.isActive,
  'is_deleted': instance.isDeleted,
  'deleted_at': instance.deletedAt,
  'profile_picture': instance.profilePicture,
  'group_type': instance.groupType,
  'created_at': instance.createdAt?.toIso8601String(),
  'updated_at': instance.updatedAt?.toIso8601String(),
  'members': instance.members,
};

Member _$MemberFromJson(Map<String, dynamic> json) => Member(
  id: (json['id'] as num?)?.toInt(),
  groupId: (json['group_id'] as num?)?.toInt(),
  userId: (json['user_id'] as num?)?.toInt(),
  isAdmin: (json['is_admin'] as num?)?.toInt(),
  leftAt: json['left_at'],
  createdAt:
      json['created_at'] == null
          ? null
          : DateTime.parse(json['created_at'] as String),
  updatedAt:
      json['updated_at'] == null
          ? null
          : DateTime.parse(json['updated_at'] as String),
  user:
      json['user'] == null
          ? null
          : User.fromJson(json['user'] as Map<String, dynamic>),
);

Map<String, dynamic> _$MemberToJson(Member instance) => <String, dynamic>{
  'id': instance.id,
  'group_id': instance.groupId,
  'user_id': instance.userId,
  'is_admin': instance.isAdmin,
  'left_at': instance.leftAt,
  'created_at': instance.createdAt?.toIso8601String(),
  'updated_at': instance.updatedAt?.toIso8601String(),
  'user': instance.user,
};

User _$UserFromJson(Map<String, dynamic> json) => User(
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

Map<String, dynamic> _$UserToJson(User instance) => <String, dynamic>{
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
