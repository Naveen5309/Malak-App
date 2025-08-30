import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:malak/features/home_features/contacts/params/create_group_parm.dart';

class CreateGroupNotifier extends Notifier<CreateGroup> {
  @override
  CreateGroup build() => CreateGroup.empty();

  void updateGroupName(String name) => state = state.copyWith(group_name: name);
  void updateIds(List<int> userIds) {
    state = state.copyWith(user_ids: userIds);
  }

  void updateProfilePicture(String profilePicture) =>
      state = state.copyWith(profile_picture: profilePicture);
  void updateGroupType(String groupType) => state = state.copyWith(group_type: groupType);
  void updateGroupDescription(String groupDescription) =>
      state = state.copyWith(group_description: groupDescription);

  void resetForm() => state = CreateGroup.empty();
}
