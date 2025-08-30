// dart format width=80
// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'create_group_parm.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CreateGroup {

 String get group_name; List<int> get user_ids; String get profile_picture; String get group_description; String get group_type;
/// Create a copy of CreateGroup
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CreateGroupCopyWith<CreateGroup> get copyWith => _$CreateGroupCopyWithImpl<CreateGroup>(this as CreateGroup, _$identity);

  /// Serializes this CreateGroup to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CreateGroup&&(identical(other.group_name, group_name) || other.group_name == group_name)&&const DeepCollectionEquality().equals(other.user_ids, user_ids)&&(identical(other.profile_picture, profile_picture) || other.profile_picture == profile_picture)&&(identical(other.group_description, group_description) || other.group_description == group_description)&&(identical(other.group_type, group_type) || other.group_type == group_type));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,group_name,const DeepCollectionEquality().hash(user_ids),profile_picture,group_description,group_type);

@override
String toString() {
  return 'CreateGroup(group_name: $group_name, user_ids: $user_ids, profile_picture: $profile_picture, group_description: $group_description, group_type: $group_type)';
}


}

/// @nodoc
abstract mixin class $CreateGroupCopyWith<$Res>  {
  factory $CreateGroupCopyWith(CreateGroup value, $Res Function(CreateGroup) _then) = _$CreateGroupCopyWithImpl;
@useResult
$Res call({
 String group_name, List<int> user_ids, String profile_picture, String group_description, String group_type
});




}
/// @nodoc
class _$CreateGroupCopyWithImpl<$Res>
    implements $CreateGroupCopyWith<$Res> {
  _$CreateGroupCopyWithImpl(this._self, this._then);

  final CreateGroup _self;
  final $Res Function(CreateGroup) _then;

/// Create a copy of CreateGroup
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? group_name = null,Object? user_ids = null,Object? profile_picture = null,Object? group_description = null,Object? group_type = null,}) {
  return _then(_self.copyWith(
group_name: null == group_name ? _self.group_name : group_name // ignore: cast_nullable_to_non_nullable
as String,user_ids: null == user_ids ? _self.user_ids : user_ids // ignore: cast_nullable_to_non_nullable
as List<int>,profile_picture: null == profile_picture ? _self.profile_picture : profile_picture // ignore: cast_nullable_to_non_nullable
as String,group_description: null == group_description ? _self.group_description : group_description // ignore: cast_nullable_to_non_nullable
as String,group_type: null == group_type ? _self.group_type : group_type // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// @nodoc
@JsonSerializable()

class _CreateGroup implements CreateGroup {
  const _CreateGroup({required this.group_name, required final  List<int> user_ids, this.profile_picture = '', this.group_description = '', this.group_type = ''}): _user_ids = user_ids;
  factory _CreateGroup.fromJson(Map<String, dynamic> json) => _$CreateGroupFromJson(json);

@override final  String group_name;
 final  List<int> _user_ids;
@override List<int> get user_ids {
  if (_user_ids is EqualUnmodifiableListView) return _user_ids;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_user_ids);
}

@override@JsonKey() final  String profile_picture;
@override@JsonKey() final  String group_description;
@override@JsonKey() final  String group_type;

/// Create a copy of CreateGroup
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CreateGroupCopyWith<_CreateGroup> get copyWith => __$CreateGroupCopyWithImpl<_CreateGroup>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CreateGroupToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CreateGroup&&(identical(other.group_name, group_name) || other.group_name == group_name)&&const DeepCollectionEquality().equals(other._user_ids, _user_ids)&&(identical(other.profile_picture, profile_picture) || other.profile_picture == profile_picture)&&(identical(other.group_description, group_description) || other.group_description == group_description)&&(identical(other.group_type, group_type) || other.group_type == group_type));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,group_name,const DeepCollectionEquality().hash(_user_ids),profile_picture,group_description,group_type);

@override
String toString() {
  return 'CreateGroup(group_name: $group_name, user_ids: $user_ids, profile_picture: $profile_picture, group_description: $group_description, group_type: $group_type)';
}


}

/// @nodoc
abstract mixin class _$CreateGroupCopyWith<$Res> implements $CreateGroupCopyWith<$Res> {
  factory _$CreateGroupCopyWith(_CreateGroup value, $Res Function(_CreateGroup) _then) = __$CreateGroupCopyWithImpl;
@override @useResult
$Res call({
 String group_name, List<int> user_ids, String profile_picture, String group_description, String group_type
});




}
/// @nodoc
class __$CreateGroupCopyWithImpl<$Res>
    implements _$CreateGroupCopyWith<$Res> {
  __$CreateGroupCopyWithImpl(this._self, this._then);

  final _CreateGroup _self;
  final $Res Function(_CreateGroup) _then;

/// Create a copy of CreateGroup
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? group_name = null,Object? user_ids = null,Object? profile_picture = null,Object? group_description = null,Object? group_type = null,}) {
  return _then(_CreateGroup(
group_name: null == group_name ? _self.group_name : group_name // ignore: cast_nullable_to_non_nullable
as String,user_ids: null == user_ids ? _self._user_ids : user_ids // ignore: cast_nullable_to_non_nullable
as List<int>,profile_picture: null == profile_picture ? _self.profile_picture : profile_picture // ignore: cast_nullable_to_non_nullable
as String,group_description: null == group_description ? _self.group_description : group_description // ignore: cast_nullable_to_non_nullable
as String,group_type: null == group_type ? _self.group_type : group_type // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
