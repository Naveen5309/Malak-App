import 'package:freezed_annotation/freezed_annotation.dart';
part 'get_messages.g.dart';

@JsonSerializable()
class GetMessages {
  @JsonKey(name: "status")
  String? status;
  @JsonKey(name: "message")
  String? message;
  @JsonKey(name: "data")
  Data? data;

  GetMessages({this.status, this.message, this.data});

  factory GetMessages.fromJson(Map<String, dynamic> json) =>
      _$GetMessagesFromJson(json);

  Map<String, dynamic> toJson() => _$GetMessagesToJson(this);
}

@JsonSerializable()
class Data {
  @JsonKey(name: "current_page")
  int? currentPage;
  @JsonKey(name: "data")
  List<Messages>? data;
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
class Messages {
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
  Sender? sender;
 @JsonKey(name: "message_reactions")
    List<MessageReaction>? messageReactions;

  Messages({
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
    this.messageReactions
  });

  factory Messages.fromJson(Map<String, dynamic> json) =>
      _$MessagesFromJson(json);

  Map<String, dynamic> toJson() => _$MessagesToJson(this);
}
@JsonSerializable()
class MessageReaction {
    @JsonKey(name: "id")
    int id;
    @JsonKey(name: "message_id")
    int messageId;
    @JsonKey(name: "user_id")
    int userId;
    @JsonKey(name: "reaction")
    String reaction;
    @JsonKey(name: "created_at")
    String createdAt;
    @JsonKey(name: "updated_at")
    String updatedAt;
    @JsonKey(name: "user")
    Sender user;

    MessageReaction({
        required this.id,
        required this.messageId,
        required this.userId,
        required this.reaction,
        required this.createdAt,
        required this.updatedAt,
        required this.user,
    });

    factory MessageReaction.fromJson(Map<String, dynamic> json) => _$MessageReactionFromJson(json);

    Map<String, dynamic> toJson() => _$MessageReactionToJson(this);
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
