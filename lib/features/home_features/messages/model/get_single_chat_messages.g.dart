// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_single_chat_messages.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GetSingleChatMessages _$GetSingleChatMessagesFromJson(
  Map<String, dynamic> json,
) => GetSingleChatMessages(
  status: json['status'] as String?,
  message: json['message'] as String?,
  data:
      json['data'] == null
          ? null
          : Data.fromJson(json['data'] as Map<String, dynamic>),
);

Map<String, dynamic> _$GetSingleChatMessagesToJson(
  GetSingleChatMessages instance,
) => <String, dynamic>{
  'status': instance.status,
  'message': instance.message,
  'data': instance.data,
};

Data _$DataFromJson(Map<String, dynamic> json) => Data(
  currentPage: (json['current_page'] as num?)?.toInt(),
  data: _parseInfoList(json['data']),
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

Map<String, dynamic> _$DataToJson(Data instance) => <String, dynamic>{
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

Info _$InfoFromJson(Map<String, dynamic> json) => Info(
  type: json['type'] as String?,
  withUserId: (json['with_user_id'] as num?)?.toInt(),
  withUserName: json['with_user_name'] as String?,
  withUserPicture: json['with_user_picture'] as String?,
  latestMessage:
      json['latest_message'] == null
          ? null
          : LatestMessage.fromJson(
            json['latest_message'] as Map<String, dynamic>,
          ),
  unreadCount: (json['unread_count'] as num?)?.toInt(),
  sharedTag: (json['shared_tag'] as num?)?.toInt(),
  createdAt:
      json['created_at'] == null
          ? null
          : DateTime.parse(json['created_at'] as String),
);

Map<String, dynamic> _$InfoToJson(Info instance) => <String, dynamic>{
  'type': instance.type,
  'with_user_id': instance.withUserId,
  'with_user_name': instance.withUserName,
  'with_user_picture': instance.withUserPicture,
  'latest_message': instance.latestMessage,
  'unread_count': instance.unreadCount,
  'shared_tag': instance.sharedTag,
  'created_at': instance.createdAt?.toIso8601String(),
};

LatestMessage _$LatestMessageFromJson(Map<String, dynamic> json) =>
    LatestMessage(
      id: (json['id'] as num?)?.toInt(),
      fromUserId: (json['from_user_id'] as num?)?.toInt(),
      groupId: json['group_id'],
      toUserId: (json['to_user_id'] as num?)?.toInt(),
      message: json['message'] as String?,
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
    );

Map<String, dynamic> _$LatestMessageToJson(LatestMessage instance) =>
    <String, dynamic>{
      'id': instance.id,
      'from_user_id': instance.fromUserId,
      'group_id': instance.groupId,
      'to_user_id': instance.toUserId,
      'message': instance.message,
      'media_url': instance.mediaUrl,
      'reply_to_id': instance.replyToId,
      'is_group_message': instance.isGroupMessage,
      'reactions': instance.reactions,
      'read_by': instance.readBy,
      'created_at': instance.createdAt?.toIso8601String(),
      'updated_at': instance.updatedAt?.toIso8601String(),
      'sender': instance.sender,
      'recipient': instance.recipient,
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
