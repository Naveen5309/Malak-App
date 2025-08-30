import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:malak/features/home_features/home_pages/model/shareing_model.dart';
import 'package:intl/intl.dart';

class ShareingNotifier extends Notifier<ShareForm> {
  @override
  ShareForm build() => ShareForm.empty();

  void updateMessage(String message) => state = state.copyWith(message: message);
  void updateGroupId(String groupId) => state = state.copyWith(group_id: groupId);
  void updateUserId(int userId) => state = state.copyWith(to_user_id: userId);
  void updateAudioFile(String media_url) => state = state.copyWith(media_url: media_url);
  void updateIsGroupMessage(int groupMessage) =>
      state = state.copyWith(is_group_message: groupMessage);
void updateScheduledAt(DateTime dateTime) {
  final formatted = DateFormat('yyyy-MM-dd HH:mm:ss').format(dateTime);
  state = state.copyWith(scheduled_at: formatted);
}
  void resetForm() => state = ShareForm.empty();
}
