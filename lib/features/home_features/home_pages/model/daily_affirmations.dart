import 'package:freezed_annotation/freezed_annotation.dart';
part 'daily_affirmations.g.dart';

@JsonSerializable()
class DailyAffirmations {
  @JsonKey(name: "status")
  bool? status;
  @JsonKey(name: "message")
  String? message;
  @JsonKey(name: "data")
  List<DailyAffirmation>? data;

  DailyAffirmations({this.status, this.message, this.data});

  factory DailyAffirmations.fromJson(Map<String, dynamic> json) =>
      _$DailyAffirmationsFromJson(json);

  Map<String, dynamic> toJson() => _$DailyAffirmationsToJson(this);
}

@JsonSerializable()
class DailyAffirmation {
  @JsonKey(name: "id")
  int? id;
  @JsonKey(name: "content")
  String? content;
  @JsonKey(name: "scheduled_at")
  String? scheduledAt;
  @JsonKey(name: "status")
  String? status;
  @JsonKey(name: "created_at")
  String? createdAt;
  @JsonKey(name: "updated_at")
  String? updatedAt;

  DailyAffirmation({
    this.id,
    this.content,
    this.scheduledAt,
    this.status,
    this.createdAt,
    this.updatedAt,
  });

  factory DailyAffirmation.fromJson(Map<String, dynamic> json) => _$DailyAffirmationFromJson(json);

  Map<String, dynamic> toJson() => _$DailyAffirmationToJson(this);
}
