
import 'package:malak/features/home_features/messages/notifier/provider/block_users.dart';
import 'package:malak/features/home_features/messages/state/chat_state.dart';
import 'package:malak/core/service/auth_service.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
part 'chat_notifier.g.dart';

@riverpod
class ChatNotifier extends _$ChatNotifier {
  @override
  @override
  FutureOr<ChatState?> build() {
    return null;
  }

  Future<void> markAsRead(int userId, int isGroupMessage) async {
    state = await AsyncValue.guard(() async {
      final result = await ref.watch(authServiceProvider).markAsRead(userId, isGroupMessage);
  
      // ref.invalidate(getFeedProvider);
      return ChatState(chatState: ChatStateEvent.markAsRead, response: result);
    });
  }

  Future<void> markAsGroupRead(int groupId, int isGroupMessage) async {
    state = await AsyncValue.guard(() async {
      final result = await ref.watch(authServiceProvider).markAsGroupRead(groupId, isGroupMessage);
      // ref.invalidate(getFeedProvider);
      return ChatState(chatState: ChatStateEvent.markAsRead, response: result);
    });
  }
  

  Future<void> block(int userId, ) async {
    // state = AsyncLoading();
    state = await AsyncValue.guard(() async {
      final result = await ref.watch(authServiceProvider).blockUser(userId);
      ref.invalidate(getBlockUsersProvider);
      return ChatState(chatState: ChatStateEvent.block, response: result);
    });
  }

  Future<void> unBlock(int userId) async {
    // state = AsyncLoading();
    state = await AsyncValue.guard(() async {
      final result = await ref.watch(authServiceProvider).unBlockUser(userId);
      ref.invalidate(getBlockUsersProvider);
      return ChatState(chatState: ChatStateEvent.unblock, response: result);
    });
  }

  Future<void> messageReaction(int messageId, String reaction) async {
    state = await AsyncValue.guard(() async {
      final result = await ref.watch(authServiceProvider).messageReactions(messageId, reaction);
      return ChatState(chatState: ChatStateEvent.messageReaction, response: result);
    });
  }
  Future<void> removeMessageReaction(int messageId) async {
    state = await AsyncValue.guard(() async {
      final result = await ref.watch(authServiceProvider).removeMessageReactions(messageId,);
      return ChatState(chatState: ChatStateEvent.removeReaction, response: result);
    });
  }
}
