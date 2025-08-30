// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_contacts.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GetContacts _$GetContactsFromJson(Map<String, dynamic> json) => GetContacts(
  status: json['status'] as String?,
  data:
      (json['data'] as List<dynamic>?)
          ?.map((e) => Datum.fromJson(e as Map<String, dynamic>))
          .toList(),
);

Map<String, dynamic> _$GetContactsToJson(GetContacts instance) =>
    <String, dynamic>{'status': instance.status, 'data': instance.data};

Datum _$DatumFromJson(Map<String, dynamic> json) => Datum(
  id: (json['id'] as num?)?.toInt(),
  userId: (json['user_id'] as num?)?.toInt(),
  name: json['name'] as String?,
  phone: json['phone'] as String?,
  email: json['email'],
  countryCode: json['country_code'] as String?,
  profilePicture: json['profile_picture'],
  createdAt:
      json['created_at'] == null
          ? null
          : DateTime.parse(json['created_at'] as String),
  updatedAt:
      json['updated_at'] == null
          ? null
          : DateTime.parse(json['updated_at'] as String),
  needInvite: (json['need_invite'] as num?)?.toInt(),
);

Map<String, dynamic> _$DatumToJson(Datum instance) => <String, dynamic>{
  'id': instance.id,
  'user_id': instance.userId,
  'name': instance.name,
  'phone': instance.phone,
  'email': instance.email,
  'country_code': instance.countryCode,
  'profile_picture': instance.profilePicture,
  'created_at': instance.createdAt?.toIso8601String(),
  'updated_at': instance.updatedAt?.toIso8601String(),
  'need_invite': instance.needInvite,
};
