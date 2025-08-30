// dart format width=80
// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'shareing_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ShareForm {

 String? get group_id; int? get to_user_id; String? get message; String? get media_url; int get is_group_message; String? get scheduled_at;
/// Create a copy of ShareForm
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ShareFormCopyWith<ShareForm> get copyWith => _$ShareFormCopyWithImpl<ShareForm>(this as ShareForm, _$identity);

  /// Serializes this ShareForm to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ShareForm&&(identical(other.group_id, group_id) || other.group_id == group_id)&&(identical(other.to_user_id, to_user_id) || other.to_user_id == to_user_id)&&(identical(other.message, message) || other.message == message)&&(identical(other.media_url, media_url) || other.media_url == media_url)&&(identical(other.is_group_message, is_group_message) || other.is_group_message == is_group_message)&&(identical(other.scheduled_at, scheduled_at) || other.scheduled_at == scheduled_at));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,group_id,to_user_id,message,media_url,is_group_message,scheduled_at);

@override
String toString() {
  return 'ShareForm(group_id: $group_id, to_user_id: $to_user_id, message: $message, media_url: $media_url, is_group_message: $is_group_message, scheduled_at: $scheduled_at)';
}


}

/// @nodoc
abstract mixin class $ShareFormCopyWith<$Res>  {
  factory $ShareFormCopyWith(ShareForm value, $Res Function(ShareForm) _then) = _$ShareFormCopyWithImpl;
@useResult
$Res call({
 String? group_id, int? to_user_id, String? message, String? media_url, int is_group_message, String? scheduled_at
});




}
/// @nodoc
class _$ShareFormCopyWithImpl<$Res>
    implements $ShareFormCopyWith<$Res> {
  _$ShareFormCopyWithImpl(this._self, this._then);

  final ShareForm _self;
  final $Res Function(ShareForm) _then;

/// Create a copy of ShareForm
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? group_id = freezed,Object? to_user_id = freezed,Object? message = freezed,Object? media_url = freezed,Object? is_group_message = null,Object? scheduled_at = freezed,}) {
  return _then(_self.copyWith(
group_id: freezed == group_id ? _self.group_id : group_id // ignore: cast_nullable_to_non_nullable
as String?,to_user_id: freezed == to_user_id ? _self.to_user_id : to_user_id // ignore: cast_nullable_to_non_nullable
as int?,message: freezed == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String?,media_url: freezed == media_url ? _self.media_url : media_url // ignore: cast_nullable_to_non_nullable
as String?,is_group_message: null == is_group_message ? _self.is_group_message : is_group_message // ignore: cast_nullable_to_non_nullable
as int,scheduled_at: freezed == scheduled_at ? _self.scheduled_at : scheduled_at // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// @nodoc
@JsonSerializable()

class _ShareForm implements ShareForm {
  const _ShareForm({this.group_id, this.to_user_id, this.message, this.media_url, required this.is_group_message, this.scheduled_at});
  factory _ShareForm.fromJson(Map<String, dynamic> json) => _$ShareFormFromJson(json);

@override final  String? group_id;
@override final  int? to_user_id;
@override final  String? message;
@override final  String? media_url;
@override final  int is_group_message;
@override final  String? scheduled_at;

/// Create a copy of ShareForm
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ShareFormCopyWith<_ShareForm> get copyWith => __$ShareFormCopyWithImpl<_ShareForm>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ShareFormToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ShareForm&&(identical(other.group_id, group_id) || other.group_id == group_id)&&(identical(other.to_user_id, to_user_id) || other.to_user_id == to_user_id)&&(identical(other.message, message) || other.message == message)&&(identical(other.media_url, media_url) || other.media_url == media_url)&&(identical(other.is_group_message, is_group_message) || other.is_group_message == is_group_message)&&(identical(other.scheduled_at, scheduled_at) || other.scheduled_at == scheduled_at));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,group_id,to_user_id,message,media_url,is_group_message,scheduled_at);

@override
String toString() {
  return 'ShareForm(group_id: $group_id, to_user_id: $to_user_id, message: $message, media_url: $media_url, is_group_message: $is_group_message, scheduled_at: $scheduled_at)';
}


}

/// @nodoc
abstract mixin class _$ShareFormCopyWith<$Res> implements $ShareFormCopyWith<$Res> {
  factory _$ShareFormCopyWith(_ShareForm value, $Res Function(_ShareForm) _then) = __$ShareFormCopyWithImpl;
@override @useResult
$Res call({
 String? group_id, int? to_user_id, String? message, String? media_url, int is_group_message, String? scheduled_at
});




}
/// @nodoc
class __$ShareFormCopyWithImpl<$Res>
    implements _$ShareFormCopyWith<$Res> {
  __$ShareFormCopyWithImpl(this._self, this._then);

  final _ShareForm _self;
  final $Res Function(_ShareForm) _then;

/// Create a copy of ShareForm
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? group_id = freezed,Object? to_user_id = freezed,Object? message = freezed,Object? media_url = freezed,Object? is_group_message = null,Object? scheduled_at = freezed,}) {
  return _then(_ShareForm(
group_id: freezed == group_id ? _self.group_id : group_id // ignore: cast_nullable_to_non_nullable
as String?,to_user_id: freezed == to_user_id ? _self.to_user_id : to_user_id // ignore: cast_nullable_to_non_nullable
as int?,message: freezed == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String?,media_url: freezed == media_url ? _self.media_url : media_url // ignore: cast_nullable_to_non_nullable
as String?,is_group_message: null == is_group_message ? _self.is_group_message : is_group_message // ignore: cast_nullable_to_non_nullable
as int,scheduled_at: freezed == scheduled_at ? _self.scheduled_at : scheduled_at // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
