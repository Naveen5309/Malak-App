import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:malak/features/home_features/messages/model/get_single_chat_messages.dart';
import 'package:malak/core/service/auth_service.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
part 'get_single_chat_message.g.dart';

@riverpod
FutureOr<GetSingleChatMessages> getSingleChatMessage(Ref ref) async {
  final message = await ref.read(authServiceProvider).getSingleChatMessages();
  return message;
}
