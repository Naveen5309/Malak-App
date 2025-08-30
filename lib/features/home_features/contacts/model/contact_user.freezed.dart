// dart format width=80
// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'contact_user.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ContactUser {

 String get name; String get country_code; String get phone; String get email; String? get profile_picture;
/// Create a copy of ContactUser
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ContactUserCopyWith<ContactUser> get copyWith => _$ContactUserCopyWithImpl<ContactUser>(this as ContactUser, _$identity);

  /// Serializes this ContactUser to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ContactUser&&(identical(other.name, name) || other.name == name)&&(identical(other.country_code, country_code) || other.country_code == country_code)&&(identical(other.phone, phone) || other.phone == phone)&&(identical(other.email, email) || other.email == email)&&(identical(other.profile_picture, profile_picture) || other.profile_picture == profile_picture));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,name,country_code,phone,email,profile_picture);

@override
String toString() {
  return 'ContactUser(name: $name, country_code: $country_code, phone: $phone, email: $email, profile_picture: $profile_picture)';
}


}

/// @nodoc
abstract mixin class $ContactUserCopyWith<$Res>  {
  factory $ContactUserCopyWith(ContactUser value, $Res Function(ContactUser) _then) = _$ContactUserCopyWithImpl;
@useResult
$Res call({
 String name, String country_code, String phone, String email, String? profile_picture
});




}
/// @nodoc
class _$ContactUserCopyWithImpl<$Res>
    implements $ContactUserCopyWith<$Res> {
  _$ContactUserCopyWithImpl(this._self, this._then);

  final ContactUser _self;
  final $Res Function(ContactUser) _then;

/// Create a copy of ContactUser
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = null,Object? country_code = null,Object? phone = null,Object? email = null,Object? profile_picture = freezed,}) {
  return _then(_self.copyWith(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,country_code: null == country_code ? _self.country_code : country_code // ignore: cast_nullable_to_non_nullable
as String,phone: null == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String,email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,profile_picture: freezed == profile_picture ? _self.profile_picture : profile_picture // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// @nodoc
@JsonSerializable()

class _ContactUser implements ContactUser {
  const _ContactUser({required this.name, this.country_code = '1', required this.phone, this.email = '', this.profile_picture});
  factory _ContactUser.fromJson(Map<String, dynamic> json) => _$ContactUserFromJson(json);

@override final  String name;
@override@JsonKey() final  String country_code;
@override final  String phone;
@override@JsonKey() final  String email;
@override final  String? profile_picture;

/// Create a copy of ContactUser
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ContactUserCopyWith<_ContactUser> get copyWith => __$ContactUserCopyWithImpl<_ContactUser>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ContactUserToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ContactUser&&(identical(other.name, name) || other.name == name)&&(identical(other.country_code, country_code) || other.country_code == country_code)&&(identical(other.phone, phone) || other.phone == phone)&&(identical(other.email, email) || other.email == email)&&(identical(other.profile_picture, profile_picture) || other.profile_picture == profile_picture));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,name,country_code,phone,email,profile_picture);

@override
String toString() {
  return 'ContactUser(name: $name, country_code: $country_code, phone: $phone, email: $email, profile_picture: $profile_picture)';
}


}

/// @nodoc
abstract mixin class _$ContactUserCopyWith<$Res> implements $ContactUserCopyWith<$Res> {
  factory _$ContactUserCopyWith(_ContactUser value, $Res Function(_ContactUser) _then) = __$ContactUserCopyWithImpl;
@override @useResult
$Res call({
 String name, String country_code, String phone, String email, String? profile_picture
});




}
/// @nodoc
class __$ContactUserCopyWithImpl<$Res>
    implements _$ContactUserCopyWith<$Res> {
  __$ContactUserCopyWithImpl(this._self, this._then);

  final _ContactUser _self;
  final $Res Function(_ContactUser) _then;

/// Create a copy of ContactUser
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = null,Object? country_code = null,Object? phone = null,Object? email = null,Object? profile_picture = freezed,}) {
  return _then(_ContactUser(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,country_code: null == country_code ? _self.country_code : country_code // ignore: cast_nullable_to_non_nullable
as String,phone: null == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String,email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,profile_picture: freezed == profile_picture ? _self.profile_picture : profile_picture // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
