// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_user_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GetUserMessages _$GetUserMessagesFromJson(Map<String, dynamic> json) =>
    GetUserMessages(
      status: json['status'] as String?,
      message: json['message'] as String?,
      data:
          json['data'] == null
              ? null
              : Datas.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$GetUserMessagesToJson(GetUserMessages instance) =>
    <String, dynamic>{
      'status': instance.status,
      'message': instance.message,
      'data': instance.data,
    };

Datas _$DatasFromJson(Map<String, dynamic> json) => Datas(
  currentPage: (json['current_page'] as num?)?.toInt(),
  data:
      (json['data'] as List<dynamic>?)
          ?.map((e) => User.fromJson(e as Map<String, dynamic>))
          .toList(),
  firstPageUrl: json['first_page_url'] as String?,
  from: (json['from'] as num?)?.toInt(),
  lastPage: (json['last_page'] as num?)?.toInt(),
  lastPageUrl: json['last_page_url'] as String?,
  links:
      (json['links'] as List<dynamic>?)
          ?.map((e) => Link.fromJson(e as Map<String, dynamic>))
          .toList(),
  nextPageUrl: json['next_page_url'],
  path: json['path'] as String?,
  perPage: (json['per_page'] as num?)?.toInt(),
  prevPageUrl: json['prev_page_url'],
  to: (json['to'] as num?)?.toInt(),
  total: (json['total'] as num?)?.toInt(),
);

Map<String, dynamic> _$DatasToJson(Datas instance) => <String, dynamic>{
  'current_page': instance.currentPage,
  'data': instance.data,
  'first_page_url': instance.firstPageUrl,
  'from': instance.from,
  'last_page': instance.lastPage,
  'last_page_url': instance.lastPageUrl,
  'links': instance.links,
  'next_page_url': instance.nextPageUrl,
  'path': instance.path,
  'per_page': instance.perPage,
  'prev_page_url': instance.prevPageUrl,
  'to': instance.to,
  'total': instance.total,
};

User _$UserFromJson(Map<String, dynamic> json) => User(
  id: (json['id'] as num?)?.toInt(),
  fromUserId: (json['from_user_id'] as num?)?.toInt(),
  groupId: json['group_id'],
  toUserId: (json['to_user_id'] as num?)?.toInt(),
  message: json['message'] as String?,
  scheduledAt: json['scheduled_at'] as String?,
  scheduleStatus: json['schedule_status'] as String?,
  mediaUrl: json['media_url'],
  replyToId: json['reply_to_id'],
  isGroupMessage: (json['is_group_message'] as num?)?.toInt(),
  reactions: json['reactions'] as String?,
  readBy: json['read_by'] as String?,
  createdAt:
      json['created_at'] == null
          ? null
          : DateTime.parse(json['created_at'] as String),
  updatedAt:
      json['updated_at'] == null
          ? null
          : DateTime.parse(json['updated_at'] as String),
  sender:
      json['sender'] == null
          ? null
          : Recipient.fromJson(json['sender'] as Map<String, dynamic>),
  recipient:
      json['recipient'] == null
          ? null
          : Recipient.fromJson(json['recipient'] as Map<String, dynamic>),
  messageReactions:
      (json['message_reactions'] as List<dynamic>?)
          ?.map((e) => MessageReaction.fromJson(e as Map<String, dynamic>))
          .toList(),
);

Map<String, dynamic> _$UserToJson(User instance) => <String, dynamic>{
  'id': instance.id,
  'from_user_id': instance.fromUserId,
  'group_id': instance.groupId,
  'to_user_id': instance.toUserId,
  'message': instance.message,
  'scheduled_at': instance.scheduledAt,
  'schedule_status': instance.scheduleStatus,
  'media_url': instance.mediaUrl,
  'reply_to_id': instance.replyToId,
  'is_group_message': instance.isGroupMessage,
  'reactions': instance.reactions,
  'read_by': instance.readBy,
  'created_at': instance.createdAt?.toIso8601String(),
  'updated_at': instance.updatedAt?.toIso8601String(),
  'sender': instance.sender,
  'recipient': instance.recipient,
  'message_reactions': instance.messageReactions,
};

MessageReaction _$MessageReactionFromJson(Map<String, dynamic> json) =>
    MessageReaction(
      id: (json['id'] as num).toInt(),
      messageId: (json['message_id'] as num).toInt(),
      userId: (json['user_id'] as num).toInt(),
      reaction: json['reaction'] as String,
      createdAt: json['created_at'] as String,
      updatedAt: json['updated_at'] as String,
      user: Recipient.fromJson(json['user'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$MessageReactionToJson(MessageReaction instance) =>
    <String, dynamic>{
      'id': instance.id,
      'message_id': instance.messageId,
      'user_id': instance.userId,
      'reaction': instance.reaction,
      'created_at': instance.createdAt,
      'updated_at': instance.updatedAt,
      'user': instance.user,
    };

Recipient _$RecipientFromJson(Map<String, dynamic> json) => Recipient(
  id: (json['id'] as num?)?.toInt(),
  name: json['name'] as String?,
  profilePicture: json['profile_picture'] as String?,
);

Map<String, dynamic> _$RecipientToJson(Recipient instance) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'profile_picture': instance.profilePicture,
};

Link _$LinkFromJson(Map<String, dynamic> json) => Link(
  url: json['url'] as String?,
  label: json['label'] as String?,
  active: json['active'] as bool?,
);

Map<String, dynamic> _$LinkToJson(Link instance) => <String, dynamic>{
  'url': instance.url,
  'label': instance.label,
  'active': instance.active,
};
