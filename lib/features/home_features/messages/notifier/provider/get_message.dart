import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:malak/features/home_features/messages/model/get_messages.dart';
import 'package:malak/core/service/auth_service.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
part 'get_message.g.dart';

@riverpod
FutureOr<GetMessages> getMessages(Ref ref, String? groupId, int isGroupMessage) async {
  final message = await ref.read(authServiceProvider).getMessages(groupId, isGroupMessage);
  return message;
}
