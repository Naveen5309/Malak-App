import 'dart:async';
import 'package:malak/features/home_features/contacts/notifier/provider/create_group_provider.dart';
import 'package:malak/features/home_features/contacts/state/create_group.dart';
import 'package:malak/core/service/auth_service.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
part 'create_group_notifier.g.dart';

@riverpod
class CreateGroupNotifier extends _$CreateGroupNotifier {
  @override
  FutureOr<CreateGroupState?> build() {
    return null;
  }

  Future<void> createGroup() async {
    state = const AsyncLoading();
    await Future.delayed(Duration(seconds: 1));
    state = await AsyncValue.guard(() async {
      final profileData = ref.watch(createGroupProvider);
      final updateResult = await ref.watch(authServiceProvider).createGroup(profileData);
      // ref.invalidate(getGroupsProvider);
      return CreateGroupState(
        groupEvent: CreateGroupStateEvent.createGroup,
        response: updateResult,
      );
    });
  }

  Future<void> logout() async {
    state = const AsyncLoading();
    await Future.delayed(Duration(seconds: 1));
    state = await AsyncValue.guard(() async {
      final updateResult = await ref.watch(authServiceProvider).logout();
      // ref.invalidate(getGroupsProvider);
      return CreateGroupState(groupEvent: CreateGroupStateEvent.logout, response: updateResult);
    });
  }
}
