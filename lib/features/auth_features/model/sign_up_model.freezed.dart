// dart format width=80
// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'sign_up_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$SignupForm {

 String get name; String get email; String get country_code; String get phone; String get address; String get city; String get state; String get profile_picture; String get zip_code; String get latitude; String get longitude; String get fcm_token;
/// Create a copy of SignupForm
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SignupFormCopyWith<SignupForm> get copyWith => _$SignupFormCopyWithImpl<SignupForm>(this as SignupForm, _$identity);

  /// Serializes this SignupForm to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SignupForm&&(identical(other.name, name) || other.name == name)&&(identical(other.email, email) || other.email == email)&&(identical(other.country_code, country_code) || other.country_code == country_code)&&(identical(other.phone, phone) || other.phone == phone)&&(identical(other.address, address) || other.address == address)&&(identical(other.city, city) || other.city == city)&&(identical(other.state, state) || other.state == state)&&(identical(other.profile_picture, profile_picture) || other.profile_picture == profile_picture)&&(identical(other.zip_code, zip_code) || other.zip_code == zip_code)&&(identical(other.latitude, latitude) || other.latitude == latitude)&&(identical(other.longitude, longitude) || other.longitude == longitude)&&(identical(other.fcm_token, fcm_token) || other.fcm_token == fcm_token));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,name,email,country_code,phone,address,city,state,profile_picture,zip_code,latitude,longitude,fcm_token);

@override
String toString() {
  return 'SignupForm(name: $name, email: $email, country_code: $country_code, phone: $phone, address: $address, city: $city, state: $state, profile_picture: $profile_picture, zip_code: $zip_code, latitude: $latitude, longitude: $longitude, fcm_token: $fcm_token)';
}


}

/// @nodoc
abstract mixin class $SignupFormCopyWith<$Res>  {
  factory $SignupFormCopyWith(SignupForm value, $Res Function(SignupForm) _then) = _$SignupFormCopyWithImpl;
@useResult
$Res call({
 String name, String email, String country_code, String phone, String address, String city, String state, String profile_picture, String zip_code, String latitude, String longitude, String fcm_token
});




}
/// @nodoc
class _$SignupFormCopyWithImpl<$Res>
    implements $SignupFormCopyWith<$Res> {
  _$SignupFormCopyWithImpl(this._self, this._then);

  final SignupForm _self;
  final $Res Function(SignupForm) _then;

/// Create a copy of SignupForm
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = null,Object? email = null,Object? country_code = null,Object? phone = null,Object? address = null,Object? city = null,Object? state = null,Object? profile_picture = null,Object? zip_code = null,Object? latitude = null,Object? longitude = null,Object? fcm_token = null,}) {
  return _then(_self.copyWith(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,country_code: null == country_code ? _self.country_code : country_code // ignore: cast_nullable_to_non_nullable
as String,phone: null == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String,address: null == address ? _self.address : address // ignore: cast_nullable_to_non_nullable
as String,city: null == city ? _self.city : city // ignore: cast_nullable_to_non_nullable
as String,state: null == state ? _self.state : state // ignore: cast_nullable_to_non_nullable
as String,profile_picture: null == profile_picture ? _self.profile_picture : profile_picture // ignore: cast_nullable_to_non_nullable
as String,zip_code: null == zip_code ? _self.zip_code : zip_code // ignore: cast_nullable_to_non_nullable
as String,latitude: null == latitude ? _self.latitude : latitude // ignore: cast_nullable_to_non_nullable
as String,longitude: null == longitude ? _self.longitude : longitude // ignore: cast_nullable_to_non_nullable
as String,fcm_token: null == fcm_token ? _self.fcm_token : fcm_token // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// @nodoc
@JsonSerializable()

class _SignupForm implements SignupForm {
  const _SignupForm({required this.name, required this.email, required this.country_code, required this.phone, required this.address, required this.city, required this.state, this.profile_picture = '', this.zip_code = '3455', this.latitude = '0', this.longitude = '0', this.fcm_token = '90823409234sdfd8f79sd'});
  factory _SignupForm.fromJson(Map<String, dynamic> json) => _$SignupFormFromJson(json);

@override final  String name;
@override final  String email;
@override final  String country_code;
@override final  String phone;
@override final  String address;
@override final  String city;
@override final  String state;
@override@JsonKey() final  String profile_picture;
@override@JsonKey() final  String zip_code;
@override@JsonKey() final  String latitude;
@override@JsonKey() final  String longitude;
@override@JsonKey() final  String fcm_token;

/// Create a copy of SignupForm
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SignupFormCopyWith<_SignupForm> get copyWith => __$SignupFormCopyWithImpl<_SignupForm>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SignupFormToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SignupForm&&(identical(other.name, name) || other.name == name)&&(identical(other.email, email) || other.email == email)&&(identical(other.country_code, country_code) || other.country_code == country_code)&&(identical(other.phone, phone) || other.phone == phone)&&(identical(other.address, address) || other.address == address)&&(identical(other.city, city) || other.city == city)&&(identical(other.state, state) || other.state == state)&&(identical(other.profile_picture, profile_picture) || other.profile_picture == profile_picture)&&(identical(other.zip_code, zip_code) || other.zip_code == zip_code)&&(identical(other.latitude, latitude) || other.latitude == latitude)&&(identical(other.longitude, longitude) || other.longitude == longitude)&&(identical(other.fcm_token, fcm_token) || other.fcm_token == fcm_token));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,name,email,country_code,phone,address,city,state,profile_picture,zip_code,latitude,longitude,fcm_token);

@override
String toString() {
  return 'SignupForm(name: $name, email: $email, country_code: $country_code, phone: $phone, address: $address, city: $city, state: $state, profile_picture: $profile_picture, zip_code: $zip_code, latitude: $latitude, longitude: $longitude, fcm_token: $fcm_token)';
}


}

/// @nodoc
abstract mixin class _$SignupFormCopyWith<$Res> implements $SignupFormCopyWith<$Res> {
  factory _$SignupFormCopyWith(_SignupForm value, $Res Function(_SignupForm) _then) = __$SignupFormCopyWithImpl;
@override @useResult
$Res call({
 String name, String email, String country_code, String phone, String address, String city, String state, String profile_picture, String zip_code, String latitude, String longitude, String fcm_token
});




}
/// @nodoc
class __$SignupFormCopyWithImpl<$Res>
    implements _$SignupFormCopyWith<$Res> {
  __$SignupFormCopyWithImpl(this._self, this._then);

  final _SignupForm _self;
  final $Res Function(_SignupForm) _then;

/// Create a copy of SignupForm
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = null,Object? email = null,Object? country_code = null,Object? phone = null,Object? address = null,Object? city = null,Object? state = null,Object? profile_picture = null,Object? zip_code = null,Object? latitude = null,Object? longitude = null,Object? fcm_token = null,}) {
  return _then(_SignupForm(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,country_code: null == country_code ? _self.country_code : country_code // ignore: cast_nullable_to_non_nullable
as String,phone: null == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String,address: null == address ? _self.address : address // ignore: cast_nullable_to_non_nullable
as String,city: null == city ? _self.city : city // ignore: cast_nullable_to_non_nullable
as String,state: null == state ? _self.state : state // ignore: cast_nullable_to_non_nullable
as String,profile_picture: null == profile_picture ? _self.profile_picture : profile_picture // ignore: cast_nullable_to_non_nullable
as String,zip_code: null == zip_code ? _self.zip_code : zip_code // ignore: cast_nullable_to_non_nullable
as String,latitude: null == latitude ? _self.latitude : latitude // ignore: cast_nullable_to_non_nullable
as String,longitude: null == longitude ? _self.longitude : longitude // ignore: cast_nullable_to_non_nullable
as String,fcm_token: null == fcm_token ? _self.fcm_token : fcm_token // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
