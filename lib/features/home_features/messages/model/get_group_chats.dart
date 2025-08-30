import 'package:freezed_annotation/freezed_annotation.dart';
part 'get_group_chats.g.dart';

@JsonSerializable()
class GetGroupChatMessages {
  @JsonKey(name: "status")
  String? status;
  @JsonKey(name: "message")
  String? message;
  @JsonKey(name: "data")
  Data? data;

  GetGroupChatMessages({this.status, this.message, this.data});

  factory GetGroupChatMessages.fromJson(Map<String, dynamic> json) =>
      _$GetGroupChatMessagesFromJson(json);

  Map<String, dynamic> toJson() => _$GetGroupChatMessagesToJson(this);
}

@JsonSerializable()
class Data {
  @JsonKey(name: "current_page")
  int? currentPage;
  
  // Handle both object and array structures
  @JsonKey(name: "data", fromJson: _parseData)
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
  String? nextPageUrl;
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

  // Custom parser to handle both object and array structures
  static List<Groups>? _parseData(dynamic json) {
    if (json == null) return null;
    
    if (json is List) {
      // If it's already a list, parse normally
      return json.map((item) => Groups.fromJson(item as Map<String, dynamic>)).toList();
    } else if (json is Map<String, dynamic>) {
      // If it's an object/map, convert values to list
      return json.values
          .map((item) => Groups.fromJson(item as Map<String, dynamic>))
          .toList();
    }
    
    return null;
  }

  factory Data.fromJson(Map<String, dynamic> json) => _$DataFromJson(json);

  Map<String, dynamic> toJson() => _$DataToJson(this);
}

@JsonSerializable()
class Groups {
  @JsonKey(name: "type")
  String? type;
  @JsonKey(name: "group_id")
  int? groupId;
  @JsonKey(name: "group_name")
  String? groupName;
  @JsonKey(name: "group_picture")
  String? groupPicture;
  @JsonKey(name: "latest_message")
  LatestMessage? latestMessage;
  @JsonKey(name: "unread_count")
  int? unreadCount;
  @JsonKey(name: "shared_tag")
  int? sharedTag;
  @JsonKey(name: "member_count")
  int? memberCount;
  @JsonKey(name: "created_at")
  DateTime? createdAt;

  Groups({
    this.type,
    this.groupId,
    this.groupName,
    this.groupPicture,
    this.latestMessage,
    this.unreadCount,
    this.sharedTag,
    this.memberCount,
    this.createdAt,
  });

  factory Groups.fromJson(Map<String, dynamic> json) => _$GroupsFromJson(json);

  Map<String, dynamic> toJson() => _$GroupsToJson(this);
}

@JsonSerializable()
class LatestMessage {
  @JsonKey(name: "id")
  int? id;
  @JsonKey(name: "from_user_id")
  int? fromUserId;
  @JsonKey(name: "group_id")
  int? groupId;
  @JsonKey(name: "to_user_id")
  dynamic toUserId;
  @JsonKey(name: "message")
  String? message;
  @JsonKey(name: "scheduled_at")
  String? scheduledAt;
  @JsonKey(name: "schedule_status")
  String? scheduleStatus;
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
  Group? sender;
  @JsonKey(name: "group")
  Group? group;

  LatestMessage({
    this.id,
    this.fromUserId,
    this.groupId,
    this.toUserId,
    this.message,
    this.scheduledAt,
    this.scheduleStatus,
    this.mediaUrl,
    this.replyToId,
    this.isGroupMessage,
    this.reactions,
    this.readBy,
    this.createdAt,
    this.updatedAt,
    this.sender,
    this.group,
  });

  factory LatestMessage.fromJson(Map<String, dynamic> json) =>
      _$LatestMessageFromJson(json);

  Map<String, dynamic> toJson() => _$LatestMessageToJson(this);
}

@JsonSerializable()
class Sender {
  @JsonKey(name: "id")
  int? id;
  @JsonKey(name: "name")
  String? name;
  @JsonKey(name: "profile_picture")
  String? profilePicture;

  Sender({this.id, this.name, this.profilePicture});

  factory Sender.fromJson(Map<String, dynamic> json) => _$SenderFromJson(json);

  Map<String, dynamic> toJson() => _$SenderToJson(this);
}

@JsonSerializable()
class Group {
  @JsonKey(name: "id")
  int? id;
  @JsonKey(name: "name")
  String? name;
  @JsonKey(name: "profile_picture")
  String? profilePicture;

  Group({this.id, this.name, this.profilePicture});

  factory Group.fromJson(Map<String, dynamic> json) => _$GroupFromJson(json);

  Map<String, dynamic> toJson() => _$GroupToJson(this);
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