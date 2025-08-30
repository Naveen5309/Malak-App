import 'package:freezed_annotation/freezed_annotation.dart';

part 'get_single_chat_messages.g.dart';

@JsonSerializable()
class GetSingleChatMessages {
  @JsonKey(name: "status")
  String? status;

  @JsonKey(name: "message")
  String? message;

  @JsonKey(name: "data")
  Data? data;

  GetSingleChatMessages({this.status, this.message, this.data});

  factory GetSingleChatMessages.fromJson(Map<String, dynamic> json) =>
      _$GetSingleChatMessagesFromJson(json);

  Map<String, dynamic> toJson() => _$GetSingleChatMessagesToJson(this);
}

@JsonSerializable()
class Data {
  @JsonKey(name: "current_page")
  int? currentPage;

  // ✅ Custom parser handles both List and Map structures
  @JsonKey(name: "data", fromJson: _parseInfoList)
  List<Info>? data;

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

// ✅ Custom parser to handle both object and array structures
List<Info>? _parseInfoList(dynamic json) {
  if (json == null) return null;

  if (json is List) {
    return json.map((item) => Info.fromJson(item as Map<String, dynamic>)).toList();
  } else if (json is Map<String, dynamic>) {
    return json.values.map((item) => Info.fromJson(item as Map<String, dynamic>)).toList();
  }

  return null;
}

@JsonSerializable()
class Info {
  @JsonKey(name: "type")
  String? type;

  @JsonKey(name: "with_user_id")
  int? withUserId;

  @JsonKey(name: "with_user_name")
  String? withUserName;

  @JsonKey(name: "with_user_picture")
  String? withUserPicture;

  @JsonKey(name: "latest_message")
  LatestMessage? latestMessage;

  @JsonKey(name: "unread_count")
  int? unreadCount;

  @JsonKey(name: "shared_tag")
  int? sharedTag;

  @JsonKey(name: "created_at")
  DateTime? createdAt;

  Info({
    this.type,
    this.withUserId,
    this.withUserName,
    this.withUserPicture,
    this.latestMessage,
    this.unreadCount,
    this.sharedTag,
    this.createdAt,
  });

  factory Info.fromJson(Map<String, dynamic> json) => _$InfoFromJson(json);

  Map<String, dynamic> toJson() => _$InfoToJson(this);
}

@JsonSerializable()
class LatestMessage {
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

  LatestMessage({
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

  factory LatestMessage.fromJson(Map<String, dynamic> json) =>
      _$LatestMessageFromJson(json);

  Map<String, dynamic> toJson() => _$LatestMessageToJson(this);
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

  factory Recipient.fromJson(Map<String, dynamic> json) =>
      _$RecipientFromJson(json);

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
