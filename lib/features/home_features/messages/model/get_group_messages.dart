import 'package:freezed_annotation/freezed_annotation.dart';
part 'get_group_messages.g.dart';

@JsonSerializable()
class GetGroupMessages {
  @JsonKey(name: "status")
  String? status;
  @JsonKey(name: "message")
  String? message;
  @JsonKey(name: "data")
  Data? data;

  GetGroupMessages({this.status, this.message, this.data});

  factory GetGroupMessages.fromJson(Map<String, dynamic> json) => _$GetGroupMessagesFromJson(json);

  Map<String, dynamic> toJson() => _$GetGroupMessagesToJson(this);
}

@JsonSerializable()
class Data {
  @JsonKey(name: "current_page")
  int? currentPage;
  @JsonKey(name: "data")
  List<Groups>? data;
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
  dynamic nextPageUrl;
  @JsonKey(name: "path")
  String? path;
  @JsonKey(name: "per_page")
  int? perPage;
  @JsonKey(name: "prev_page_url")
  dynamic prevPageUrl;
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
class Groups {
  @JsonKey(name: "id")
  int? id;
  @JsonKey(name: "from_user_id")
  int? fromUserId;
  @JsonKey(name: "group_id")
  dynamic groupId;
  @JsonKey(name: "to_user_id")
  int? toUserId;
  @JsonKey(name: "message")
  String? message;
  @JsonKey(name: "media_url")
  dynamic mediaUrl;
  @JsonKey(name: "reply_to_id")
  dynamic replyToId;
  @JsonKey(name: "is_group_message")
  int? isGroupMessage;
  @JsonKey(name: "reactions")
  String? reactions;
  @JsonKey(name: "read_by")
  String? readBy;
  @JsonKey(name: "created_at")
  DateTime? createdAt;
  @JsonKey(name: "updated_at")
  DateTime? updatedAt;
  @JsonKey(name: "sender")
  Recipient? sender;
  @JsonKey(name: "recipient")
  Recipient? recipient;

  Groups({
    this.id,
    this.fromUserId,
    this.groupId,
    this.toUserId,
    this.message,
    this.mediaUrl,
    this.replyToId,
    this.isGroupMessage,
    this.reactions,
    this.readBy,
    this.createdAt,
    this.updatedAt,
    this.sender,
    this.recipient,
  });

  factory Groups.fromJson(Map<String, dynamic> json) => _$GroupsFromJson(json);

  Map<String, dynamic> toJson() => _$GroupsToJson(this);
}

@JsonSerializable()
class Recipient {
  @JsonKey(name: "id")
  int? id;
  @JsonKey(name: "name")
  String? name;
  @JsonKey(name: "profile_picture")
  String? profilePicture;

  Recipient({this.id, this.name, this.profilePicture});

  factory Recipient.fromJson(Map<String, dynamic> json) => _$RecipientFromJson(json);

  Map<String, dynamic> toJson() => _$RecipientToJson(this);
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
