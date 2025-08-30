// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_groups.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GetGroups _$GetGroupsFromJson(Map<String, dynamic> json) => GetGroups(
  groups:
      (json['groups'] as List<dynamic>?)
          ?.map((e) => Group.fromJson(e as Map<String, dynamic>))
          .toList(),
);

Map<String, dynamic> _$GetGroupsToJson(GetGroups instance) => <String, dynamic>{
  'groups': instance.groups,
};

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
  members: json['members'] as List<dynamic>?,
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
