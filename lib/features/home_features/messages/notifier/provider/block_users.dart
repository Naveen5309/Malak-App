import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:malak/features/home_features/messages/model/block_users.dart';
import 'package:malak/core/service/auth_service.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
part 'block_users.g.dart';

@riverpod
FutureOr<BlockedUsers> getBlockUsers(Ref ref) async {
  final userList = await ref.read(authServiceProvider).getBlockUsers();
  return userList;
}
