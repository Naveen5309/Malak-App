// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_comments.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GetComments _$GetCommentsFromJson(Map<String, dynamic> json) => GetComments(
  feedId: json['feed_id'],
  totalLikes: json['total_likes'],
  totalComments: json['total_comments'],
  isLikedByUser: json['is_liked_by_user'] as bool?,
  comments:
      (json['comments'] as List<dynamic>?)
          ?.map((e) => Comment.fromJson(e as Map<String, dynamic>))
          .toList(),
  pagination:
      json['pagination'] == null
          ? null
          : Pagination.fromJson(json['pagination'] as Map<String, dynamic>),
);

Map<String, dynamic> _$GetCommentsToJson(GetComments instance) =>
    <String, dynamic>{
      'feed_id': instance.feedId,
      'total_likes': instance.totalLikes,
      'total_comments': instance.totalComments,
      'is_liked_by_user': instance.isLikedByUser,
      'comments': instance.comments,
      'pagination': instance.pagination,
    };

Comment _$CommentFromJson(Map<String, dynamic> json) => Comment(
  id: json['id'],
  comment: json['comment'] as String?,
  createdAt:
      json['created_at'] == null
          ? null
          : DateTime.parse(json['created_at'] as String),
  user:
      json['user'] == null
          ? null
          : User.fromJson(json['user'] as Map<String, dynamic>),
);

Map<String, dynamic> _$CommentToJson(Comment instance) => <String, dynamic>{
  'id': instance.id,
  'comment': instance.comment,
  'created_at': instance.createdAt?.toIso8601String(),
  'user': instance.user,
};

User _$UserFromJson(Map<String, dynamic> json) => User(
  id: json['id'],
  name: json['name'] as String?,
  profilePicture: json['profile_picture'] as String?,
);

Map<String, dynamic> _$UserToJson(User instance) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'profile_picture': instance.profilePicture,
};

Pagination _$PaginationFromJson(Map<String, dynamic> json) => Pagination(
  currentPage: (json['current_page'] as num?)?.toInt(),
  lastPage: (json['last_page'] as num?)?.toInt(),
  perPage: (json['per_page'] as num?)?.toInt(),
  total: (json['total'] as num?)?.toInt(),
);

Map<String, dynamic> _$PaginationToJson(Pagination instance) =>
    <String, dynamic>{
      'current_page': instance.currentPage,
      'last_page': instance.lastPage,
      'per_page': instance.perPage,
      'total': instance.total,
    };
