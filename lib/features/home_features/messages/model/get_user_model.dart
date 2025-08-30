import 'package:freezed_annotation/freezed_annotation.dart';
part 'get_user_model.g.dart';

@JsonSerializable()
class GetUserMessages {
  @JsonKey(name: "status")
  String? status;
  @JsonKey(name: "message")
  String? message;
  @JsonKey(name: "data")
  Datas? data;

  GetUserMessages({this.status, this.message, this.data});

  factory GetUserMessages.fromJson(Map<String, dynamic> json) => _$GetUserMessagesFromJson(json);

  Map<String, dynamic> toJson() => _$GetUserMessagesToJson(this);
}

@JsonSerializable()
class Datas {
  @JsonKey(name: "current_page")
  int? currentPage;
  @JsonKey(name: "data")
  List<User>? data;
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

  Datas({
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

  factory Datas.fromJson(Map<String, dynamic> json) => _$DatasFromJson(json);

  Map<String, dynamic> toJson() => _$DatasToJson(this);
}

@JsonSerializable()
class User {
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
  Recipient? sender;
  @JsonKey(name: "recipient")
  Recipient? recipient;
   @JsonKey(name: "message_reactions")
    List<MessageReaction>? messageReactions;


  User({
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
    this.recipient,
    this.messageReactions
  });

  factory User.fromJson(Map<String, dynamic> json) => _$UserFromJson(json);

  Map<String, dynamic> toJson() => _$UserToJson(this);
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
    Recipient user;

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
