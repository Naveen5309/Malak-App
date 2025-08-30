import 'package:freezed_annotation/freezed_annotation.dart';
part 'group_detail.g.dart';

@JsonSerializable()
class GroupDetail {
  @JsonKey(name: "group")
  Group? group;

  GroupDetail({this.group});

  factory GroupDetail.fromJson(Map<String, dynamic> json) => _$GroupDetailFromJson(json);

  Map<String, dynamic> toJson() => _$GroupDetailToJson(this);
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
  List<Member>? members;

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

@JsonSerializable()
class Member {
  @JsonKey(name: "id")
  int? id;
  @JsonKey(name: "group_id")
  int? groupId;
  @JsonKey(name: "user_id")
  int? userId;
  @JsonKey(name: "is_admin")
  int? isAdmin;
  @JsonKey(name: "left_at")
  dynamic leftAt;
  @JsonKey(name: "created_at")
  DateTime? createdAt;
  @JsonKey(name: "updated_at")
  DateTime? updatedAt;
  @JsonKey(name: "user")
  User? user;

  Member({
    this.id,
    this.groupId,
    this.userId,
    this.isAdmin,
    this.leftAt,
    this.createdAt,
    this.updatedAt,
    this.user,
  });

  factory Member.fromJson(Map<String, dynamic> json) => _$MemberFromJson(json);

  Map<String, dynamic> toJson() => _$MemberToJson(this);
}

@JsonSerializable()
class User {
  @JsonKey(name: "id")
  int? id;
  @JsonKey(name: "name")
  String? name;
  @JsonKey(name: "email")
  String? email;
  @JsonKey(name: "email_verified_at")
  dynamic emailVerifiedAt;
  @JsonKey(name: "country_code")
  int? countryCode;
  @JsonKey(name: "phone")
  String? phone;
  @JsonKey(name: "otp")
  dynamic otp;
  @JsonKey(name: "address")
  String? address;
  @JsonKey(name: "city")
  String? city;
  @JsonKey(name: "state")
  String? state;
  @JsonKey(name: "zip_code")
  String? zipCode;
  @JsonKey(name: "latitude")
  String? latitude;
  @JsonKey(name: "longitude")
  String? longitude;
  @JsonKey(name: "profile_picture")
  String? profilePicture;
  @JsonKey(name: "fcm_token")
  String? fcmToken;
  @JsonKey(name: "last_login_at")
  DateTime? lastLoginAt;
  @JsonKey(name: "is_active")
  int? isActive;
  @JsonKey(name: "is_deleted")
  int? isDeleted;
  @JsonKey(name: "is_notifications_enabled")
  int? isNotificationsEnabled;
  @JsonKey(name: "contact_import_enabled")
  int? contactImportEnabled;
  @JsonKey(name: "deleted_at")
  dynamic deletedAt;
  @JsonKey(name: "created_at")
  DateTime? createdAt;
  @JsonKey(name: "updated_at")
  DateTime? updatedAt;

  User({
    this.id,
    this.name,
    this.email,
    this.emailVerifiedAt,
    this.countryCode,
    this.phone,
    this.otp,
    this.address,
    this.city,
    this.state,
    this.zipCode,
    this.latitude,
    this.longitude,
    this.profilePicture,
    this.fcmToken,
    this.lastLoginAt,
    this.isActive,
    this.isDeleted,
    this.isNotificationsEnabled,
    this.contactImportEnabled,
    this.deletedAt,
    this.createdAt,
    this.updatedAt,
  });

  factory User.fromJson(Map<String, dynamic> json) => _$UserFromJson(json);

  Map<String, dynamic> toJson() => _$UserToJson(this);
}
