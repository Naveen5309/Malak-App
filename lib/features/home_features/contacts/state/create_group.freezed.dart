// dart format width=80
// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'create_group.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CreateGroupState {

 CreateGroupStateEvent get groupEvent; String? get response; String? get body;
/// Create a copy of CreateGroupState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CreateGroupStateCopyWith<CreateGroupState> get copyWith => _$CreateGroupStateCopyWithImpl<CreateGroupState>(this as CreateGroupState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CreateGroupState&&(identical(other.groupEvent, groupEvent) || other.groupEvent == groupEvent)&&(identical(other.response, response) || other.response == response)&&(identical(other.body, body) || other.body == body));
}


@override
int get hashCode => Object.hash(runtimeType,groupEvent,response,body);

@override
String toString() {
  return 'CreateGroupState(groupEvent: $groupEvent, response: $response, body: $body)';
}


}

/// @nodoc
abstract mixin class $CreateGroupStateCopyWith<$Res>  {
  factory $CreateGroupStateCopyWith(CreateGroupState value, $Res Function(CreateGroupState) _then) = _$CreateGroupStateCopyWithImpl;
@useResult
$Res call({
 CreateGroupStateEvent groupEvent, String? response, String? body
});




}
/// @nodoc
class _$CreateGroupStateCopyWithImpl<$Res>
    implements $CreateGroupStateCopyWith<$Res> {
  _$CreateGroupStateCopyWithImpl(this._self, this._then);

  final CreateGroupState _self;
  final $Res Function(CreateGroupState) _then;

/// Create a copy of CreateGroupState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? groupEvent = null,Object? response = freezed,Object? body = freezed,}) {
  return _then(_self.copyWith(
groupEvent: null == groupEvent ? _self.groupEvent : groupEvent // ignore: cast_nullable_to_non_nullable
as CreateGroupStateEvent,response: freezed == response ? _self.response : response // ignore: cast_nullable_to_non_nullable
as String?,body: freezed == body ? _self.body : body // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// @nodoc


class _CreateGroupState implements CreateGroupState {
  const _CreateGroupState({required this.groupEvent, this.response, this.body});
  

@override final  CreateGroupStateEvent groupEvent;
@override final  String? response;
@override final  String? body;

/// Create a copy of CreateGroupState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CreateGroupStateCopyWith<_CreateGroupState> get copyWith => __$CreateGroupStateCopyWithImpl<_CreateGroupState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CreateGroupState&&(identical(other.groupEvent, groupEvent) || other.groupEvent == groupEvent)&&(identical(other.response, response) || other.response == response)&&(identical(other.body, body) || other.body == body));
}


@override
int get hashCode => Object.hash(runtimeType,groupEvent,response,body);

@override
String toString() {
  return 'CreateGroupState(groupEvent: $groupEvent, response: $response, body: $body)';
}


}

/// @nodoc
abstract mixin class _$CreateGroupStateCopyWith<$Res> implements $CreateGroupStateCopyWith<$Res> {
  factory _$CreateGroupStateCopyWith(_CreateGroupState value, $Res Function(_CreateGroupState) _then) = __$CreateGroupStateCopyWithImpl;
@override @useResult
$Res call({
 CreateGroupStateEvent groupEvent, String? response, String? body
});




}
/// @nodoc
class __$CreateGroupStateCopyWithImpl<$Res>
    implements _$CreateGroupStateCopyWith<$Res> {
  __$CreateGroupStateCopyWithImpl(this._self, this._then);

  final _CreateGroupState _self;
  final $Res Function(_CreateGroupState) _then;

/// Create a copy of CreateGroupState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? groupEvent = null,Object? response = freezed,Object? body = freezed,}) {
  return _then(_CreateGroupState(
groupEvent: null == groupEvent ? _self.groupEvent : groupEvent // ignore: cast_nullable_to_non_nullable
as CreateGroupStateEvent,response: freezed == response ? _self.response : response // ignore: cast_nullable_to_non_nullable
as String?,body: freezed == body ? _self.body : body // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
