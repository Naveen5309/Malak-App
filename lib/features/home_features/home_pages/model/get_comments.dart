import 'package:freezed_annotation/freezed_annotation.dart';
part 'get_comments.g.dart';

@JsonSerializable()
class GetComments {
  @JsonKey(name: "feed_id")
  dynamic feedId;
  @JsonKey(name: "total_likes")
dynamic totalLikes;
  @JsonKey(name: "total_comments")
dynamic totalComments;
  @JsonKey(name: "is_liked_by_user")
  bool? isLikedByUser;
  @JsonKey(name: "comments")
  List<Comment>? comments;
  @JsonKey(name: "pagination")
  Pagination? pagination;

  GetComments({
    this.feedId,
    this.totalLikes,
    this.totalComments,
    this.isLikedByUser,
    this.comments,
    this.pagination,
  });

  factory GetComments.fromJson(Map<String, dynamic> json) => _$GetCommentsFromJson(json);

  Map<String, dynamic> toJson() => _$GetCommentsToJson(this);
}

@JsonSerializable()
class Comment {
  @JsonKey(name: "id")
 dynamic id;
  @JsonKey(name: "comment")
  String? comment;
  @JsonKey(name: "created_at")
  DateTime? createdAt;
  @JsonKey(name: "user")
  User? user;

  Comment({this.id, this.comment, this.createdAt, this.user});

  factory Comment.fromJson(Map<String, dynamic> json) => _$CommentFromJson(json);

  Map<String, dynamic> toJson() => _$CommentToJson(this);
}

@JsonSerializable()
class User {
  @JsonKey(name: "id")
 dynamic id;
  @JsonKey(name: "name")
  String? name;
  @JsonKey(name: "profile_picture")
  String? profilePicture;

  User({this.id, this.name, this.profilePicture});

  factory User.fromJson(Map<String, dynamic> json) => _$UserFromJson(json);

  Map<String, dynamic> toJson() => _$UserToJson(this);
}

@JsonSerializable()
class Pagination {
  @JsonKey(name: "current_page")
  int? currentPage;
  @JsonKey(name: "last_page")
  int? lastPage;
  @JsonKey(name: "per_page")
  int? perPage;
  @JsonKey(name: "total")
  int? total;

  Pagination({this.currentPage, this.lastPage, this.perPage, this.total});

  factory Pagination.fromJson(Map<String, dynamic> json) => _$PaginationFromJson(json);

  Map<String, dynamic> toJson() => _$PaginationToJson(this);
}
