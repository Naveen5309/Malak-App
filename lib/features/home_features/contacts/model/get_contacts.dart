import 'package:freezed_annotation/freezed_annotation.dart';
part 'get_contacts.g.dart';
@JsonSerializable()
class GetContacts {
    @JsonKey(name: "status")
    String? status;
    @JsonKey(name: "data")
    List<Datum>? data;

    GetContacts({
        this.status,
        this.data,
    });

    factory GetContacts.fromJson(Map<String, dynamic> json) => _$GetContactsFromJson(json);

    Map<String, dynamic> toJson() => _$GetContactsToJson(this);
}

@JsonSerializable()
class Datum {
    @JsonKey(name: "id")
    int? id;
    @JsonKey(name: "user_id")
    int? userId;
    @JsonKey(name: "name")
    String? name;
    @JsonKey(name: "phone")
    String? phone;
    @JsonKey(name: "email")
    dynamic email;
    @JsonKey(name: "country_code")
    String? countryCode;
    @JsonKey(name: "profile_picture")
    dynamic profilePicture;
    @JsonKey(name: "created_at")
    DateTime? createdAt;
    @JsonKey(name: "updated_at")
    DateTime? updatedAt;
    @JsonKey(name: "need_invite")
    int? needInvite;

    Datum({
        this.id,
        this.userId,
        this.name,
        this.phone,
        this.email,
        this.countryCode,
        this.profilePicture,
        this.createdAt,
        this.updatedAt,
        this.needInvite,
    });

    factory Datum.fromJson(Map<String, dynamic> json) => _$DatumFromJson(json);

    Map<String, dynamic> toJson() => _$DatumToJson(this);
 Datum copyWith({
    int? id,
    int? userId,
    String? name,
    String? phone,
    dynamic email,
    String? countryCode,
    dynamic profilePicture,
    DateTime? createdAt,
    DateTime? updatedAt,
    int? needInvite,
  }) {
    return Datum(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      name: name ?? this.name,
      phone: phone ?? this.phone,
      email: email ?? this.email,
      countryCode: countryCode ?? this.countryCode,
      profilePicture: profilePicture ?? this.profilePicture,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      needInvite: needInvite ?? this.needInvite,
    );
  }
  // ------------ end copyWith --------------
}
