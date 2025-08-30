import 'package:freezed_annotation/freezed_annotation.dart';
 part 'get_profile.g.dart';
@JsonSerializable()
class GetProfile {
  @JsonKey(name: "status")
  String? status;
  @JsonKey(name: "data")
  Data? data;

  GetProfile({this.status, this.data});

  factory GetProfile.fromJson(Map<String, dynamic> json) => _$GetProfileFromJson(json);

  Map<String, dynamic> toJson() => _$GetProfileToJson(this);
}

@JsonSerializable()
class Data {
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

  Data({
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

  factory Data.fromJson(Map<String, dynamic> json) => _$DataFromJson(json);

  Map<String, dynamic> toJson() => _$DataToJson(this);
}
