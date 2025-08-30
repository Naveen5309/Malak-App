import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:malak/features/home_features/messages/model/get_group_chats.dart';
import 'package:malak/core/service/auth_service.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
part 'get_group_chats.g.dart';

@riverpod
FutureOr<GetGroupChatMessages> getGroupChats(Ref ref) async {
  final message = await ref.read(authServiceProvider).getGroupChatMessages();
  return message;
}
