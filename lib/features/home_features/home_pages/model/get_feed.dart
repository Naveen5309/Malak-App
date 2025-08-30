import 'package:freezed_annotation/freezed_annotation.dart';
part 'get_feed.g.dart';

@JsonSerializable()
class GetFeed {
  @JsonKey(name: "success")
  bool? success;
  @JsonKey(name: "message")
  String? message;
  @JsonKey(name: "data")
  Data? data;

  GetFeed({this.success, this.message, this.data});

  factory GetFeed.fromJson(Map<String, dynamic> json) => _$GetFeedFromJson(json);

  Map<String, dynamic> toJson() => _$GetFeedToJson(this);
}

@JsonSerializable()
class Data {
  @JsonKey(name: "current_page")
  int? currentPage;
  @JsonKey(name: "data")
  List<Feed>? data;
  @JsonKey(name: "first_page_url")
  String? firstPageUrl;
  @JsonKey(name: "from")
  int? from;
  @JsonKey(name: "last_page")
  int? lastPage;
  @JsonKey(name: "last_page_url")
  String? lastPageUrl;
  @JsonKey(name: "links")
  List<Link>? links;
  @JsonKey(name: "next_page_url")
  String? nextPageUrl;
  @JsonKey(name: "path")
  String? path;
  @JsonKey(name: "per_page")
  int? perPage;
  @JsonKey(name: "prev_page_url")
  String? prevPageUrl;
  @JsonKey(name: "to")
  int? to;
  @JsonKey(name: "total")
  int? total;

  Data({
    this.currentPage,
    this.data,
    this.firstPageUrl,
    this.from,
    this.lastPage,
    this.lastPageUrl,
    this.links,
    this.nextPageUrl,
    this.path,
    this.perPage,
    this.prevPageUrl,
    this.to,
    this.total,
  });

  factory Data.fromJson(Map<String, dynamic> json) => _$DataFromJson(json);

  Map<String, dynamic> toJson() => _$DataToJson(this);
}

@JsonSerializable()
class Feed {
  @JsonKey(name: "id")
  int? id;
  @JsonKey(name: "text")
  dynamic text;
  @JsonKey(name: "file_path")
  dynamic filePath;
  @JsonKey(name: "created_at")
  DateTime? createdAt;
  @JsonKey(name: "user")
  User? user;
  @JsonKey(name: "total_likes")
  int? totalLikes;
  @JsonKey(name: "total_comments")
  int? totalComments;
  @JsonKey(name: "is_liked_by_user")
  bool? isLikedByUser;
  @JsonKey(name: "comments")
  List<Comment>? comments;

  Feed({
    this.id,
    this.text,
    this.filePath,
    this.createdAt,
    this.user,
    this.totalLikes,
    this.totalComments,
    this.isLikedByUser,
    this.comments,
  });

  factory Feed.fromJson(Map<String, dynamic> json) => _$FeedFromJson(json);

  Map<String, dynamic> toJson() => _$FeedToJson(this);
}

@JsonSerializable()
class Comment {
  @JsonKey(name: "id")
  int? id;
  @JsonKey(name: "comment")
  String? comment;
  @JsonKey(name: "user")
  User? user;
  @JsonKey(name: "created_at")
  DateTime? createdAt;

  Comment({this.id, this.comment, this.user, this.createdAt});

  factory Comment.fromJson(Map<String, dynamic> json) => _$CommentFromJson(json);

  Map<String, dynamic> toJson() => _$CommentToJson(this);
}

@JsonSerializable()
class User {
  @JsonKey(name: "id")
  int? id;
  @JsonKey(name: "name")
  String? name;
  @JsonKey(name: "profile_picture")
  String? profilePicture;

  User({this.id, this.name, this.profilePicture});

  factory User.fromJson(Map<String, dynamic> json) => _$UserFromJson(json);

  Map<String, dynamic> toJson() => _$UserToJson(this);
}


@JsonSerializable()
class Link {
  @JsonKey(name: "url")
  String? url;
  @JsonKey(name: "label")
  String? label;
  @JsonKey(name: "active")
  bool? active;

  Link({this.url, this.label, this.active});

  factory Link.fromJson(Map<String, dynamic> json) => _$LinkFromJson(json);

  Map<String, dynamic> toJson() => _$LinkToJson(this);
}
