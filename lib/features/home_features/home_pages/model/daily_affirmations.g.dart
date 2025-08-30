// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'daily_affirmations.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

DailyAffirmations _$DailyAffirmationsFromJson(Map<String, dynamic> json) =>
    DailyAffirmations(
      status: json['status'] as bool?,
      message: json['message'] as String?,
      data:
          (json['data'] as List<dynamic>?)
              ?.map((e) => DailyAffirmation.fromJson(e as Map<String, dynamic>))
              .toList(),
    );

Map<String, dynamic> _$DailyAffirmationsToJson(DailyAffirmations instance) =>
    <String, dynamic>{
      'status': instance.status,
      'message': instance.message,
      'data': instance.data,
    };

DailyAffirmation _$DailyAffirmationFromJson(Map<String, dynamic> json) =>
    DailyAffirmation(
      id: (json['id'] as num?)?.toInt(),
      content: json['content'] as String?,
      scheduledAt: json['scheduled_at'] as String?,
      status: json['status'] as String?,
      createdAt: json['created_at'] as String?,
      updatedAt: json['updated_at'] as String?,
    );

Map<String, dynamic> _$DailyAffirmationToJson(DailyAffirmation instance) =>
    <String, dynamic>{
      'id': instance.id,
      'content': instance.content,
      'scheduled_at': instance.scheduledAt,
      'status': instance.status,
      'created_at': instance.createdAt,
      'updated_at': instance.updatedAt,
    };
