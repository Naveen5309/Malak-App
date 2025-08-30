import 'package:freezed_annotation/freezed_annotation.dart';
part 'get_groups.g.dart';

@JsonSerializable()
class GetGroups {
  @JsonKey(name: "groups")
  List<Group>? groups;

  GetGroups({this.groups});

  factory GetGroups.fromJson(Map<String, dynamic> json) => _$GetGroupsFromJson(json);

  Map<String, dynamic> toJson() => _$GetGroupsToJson(this);
}

@JsonSerializable()
class Group {
  @JsonKey(name: "id")
  int? id;
  @JsonKey(name: "unique_id")
  String? uniqueId;
  @JsonKey(name: "name")
  String? name;
  @JsonKey(name: "description")
  dynamic description;
  @JsonKey(name: "created_by")
  int? createdBy;
  @JsonKey(name: "member_count")
  int? memberCount;
  @JsonKey(name: "is_active")
  int? isActive;
  @JsonKey(name: "is_deleted")
  int? isDeleted;
  @JsonKey(name: "deleted_at")
  dynamic deletedAt;
  @JsonKey(name: "profile_picture")
  dynamic profilePicture;
  @JsonKey(name: "group_type")
  int? groupType;
  @JsonKey(name: "created_at")
  DateTime? createdAt;
  @JsonKey(name: "updated_at")
  DateTime? updatedAt;
  @JsonKey(name: "members")
  List<dynamic>? members;

  Group({
    this.id,
    this.uniqueId,
    this.name,
    this.description,
    this.createdBy,
    this.memberCount,
    this.isActive,
    this.isDeleted,
    this.deletedAt,
    this.profilePicture,
    this.groupType,
    this.createdAt,
    this.updatedAt,
    this.members,
  });

  factory Group.fromJson(Map<String, dynamic> json) => _$GroupFromJson(json);

  Map<String, dynamic> toJson() => _$GroupToJson(this);
}
