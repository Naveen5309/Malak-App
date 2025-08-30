import 'package:freezed_annotation/freezed_annotation.dart';
part 'block_users.g.dart';

@JsonSerializable()
class BlockedUsers {
  @JsonKey(name: "status")
  String? status;
  @JsonKey(name: "data")
  List<Block>? data;

  BlockedUsers({this.status, this.data});

  factory BlockedUsers.fromJson(Map<String, dynamic> json) => _$BlockedUsersFromJson(json);

  Map<String, dynamic> toJson() => _$BlockedUsersToJson(this);
}

@JsonSerializable()
class Block {
  @JsonKey(name: "id")
  int? id;
  @JsonKey(name: "user_id")
  int? userId;
  @JsonKey(name: "blocked_user_id")
  int? blockedUserId;
  @JsonKey(name: "blocked_at")
  String? blockedAt;
  @JsonKey(name: "created_at")
  String? createdAt;
  @JsonKey(name: "updated_at")
  String? updatedAt;
  @JsonKey(name: "blocked_user")
  BlockedUser? blockedUser;

  Block({
    this.id,
    this.userId,
    this.blockedUserId,
    this.blockedAt,
    this.createdAt,
    this.updatedAt,
    this.blockedUser,
  });

  factory Block.fromJson(Map<String, dynamic> json) => _$BlockFromJson(json);

  Map<String, dynamic> toJson() => _$BlockToJson(this);
}

@JsonSerializable()
class BlockedUser {
  @JsonKey(name: "id")
  int? id;
  @JsonKey(name: "name")
  String? name;
  @JsonKey(name: "email")
  dynamic email;
  @JsonKey(name: "email_verified_at")
  dynamic emailVerifiedAt;
  @JsonKey(name: "country_code")
  int? countryCode;
  @JsonKey(name: "phone")
  String? phone;
  @JsonKey(name: "otp")
  dynamic otp;
  @JsonKey(name: "address")
  dynamic address;
  @JsonKey(name: "city")
  dynamic city;
  @JsonKey(name: "state")
  dynamic state;
  @JsonKey(name: "zip_code")
  String? zipCode;
  @JsonKey(name: "latitude")
  String? latitude;
  @JsonKey(name: "longitude")
  String? longitude;
  @JsonKey(name: "profile_picture")
  dynamic profilePicture;
  @JsonKey(name: "fcm_token")
  String? fcmToken;
  @JsonKey(name: "last_login_at")
  String? lastLoginAt;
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
  String? createdAt;
  @JsonKey(name: "updated_at")
  String? updatedAt;

  BlockedUser({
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

  factory BlockedUser.fromJson(Map<String, dynamic> json) => _$BlockedUserFromJson(json);

  Map<String, dynamic> toJson() => _$BlockedUserToJson(this);
}
