// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'shareing_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ShareForm _$ShareFormFromJson(Map<String, dynamic> json) => _ShareForm(
  group_id: json['group_id'] as String?,
  to_user_id: (json['to_user_id'] as num?)?.toInt(),
  message: json['message'] as String?,
  media_url: json['media_url'] as String?,
  is_group_message: (json['is_group_message'] as num).toInt(),
  scheduled_at: json['scheduled_at'] as String?,
);

Map<String, dynamic> _$ShareFormToJson(_ShareForm instance) =>
    <String, dynamic>{
      'group_id': instance.group_id,
      'to_user_id': instance.to_user_id,
      'message': instance.message,
      'media_url': instance.media_url,
      'is_group_message': instance.is_group_message,
      'scheduled_at': instance.scheduled_at,
    };
