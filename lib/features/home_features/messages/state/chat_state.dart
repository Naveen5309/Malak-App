import 'package:freezed_annotation/freezed_annotation.dart';
part 'chat_state.freezed.dart';

@freezed
abstract class ChatState with _$ChatState {
  const factory ChatState({required ChatStateEvent chatState, String? response}) = _ChatState;
}

enum ChatStateEvent { markAsRead,block,unblock ,addReaction,messageReaction,removeReaction }
