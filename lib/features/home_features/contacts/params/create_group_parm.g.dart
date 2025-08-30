// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'create_group_parm.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_CreateGroup _$CreateGroupFromJson(Map<String, dynamic> json) => _CreateGroup(
  group_name: json['group_name'] as String,
  user_ids:
      (json['user_ids'] as List<dynamic>)
          .map((e) => (e as num).toInt())
          .toList(),
  profile_picture: json['profile_picture'] as String? ?? '',
  group_description: json['group_description'] as String? ?? '',
  group_type: json['group_type'] as String? ?? '',
);

Map<String, dynamic> _$CreateGroupToJson(_CreateGroup instance) =>
    <String, dynamic>{
      'group_name': instance.group_name,
      'user_ids': instance.user_ids,
      'profile_picture': instance.profile_picture,
      'group_description': instance.group_description,
      'group_type': instance.group_type,
    };
