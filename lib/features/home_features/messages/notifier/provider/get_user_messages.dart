import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:malak/features/home_features/messages/model/get_user_model.dart';
import 'package:malak/core/service/auth_service.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
part 'get_user_messages.g.dart';

@riverpod
FutureOr<GetUserMessages> getUserMessages(Ref ref, int userId, int isGroupMessage) async {
  final message = await ref.read(authServiceProvider).getUserMessages(userId, isGroupMessage);
  return message;
}
// import 'dart:async';
// import 'package:malak/features/home_features/model/get_user_model.dart';
// import 'package:malak/core/service/auth_service.dart';
// import 'package:riverpod_annotation/riverpod_annotation.dart';

// part 'get_user_messages.g.dart';

// @riverpod
// Stream<GetUserMessages> getUserMessagesStream(
//    ref,
//   int userId,
//   int isGroupMessage,
// ) async* {
//   final authService = ref.read(authServiceProvider);

//   while (true) {
//     final messages = await authService.getUserMessages(userId, isGroupMessage);
//     yield messages;
//     await Future.delayed(Duration(seconds: 3));
//   }
// }
