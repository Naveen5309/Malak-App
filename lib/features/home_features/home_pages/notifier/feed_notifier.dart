
import 'package:malak/features/home_features/contacts/notifier/provider/sharing_provider.dart';
import 'package:malak/features/home_features/home_pages/notifier/Provider/daily_affiremations.dart';
import 'package:malak/features/home_features/home_pages/notifier/Provider/get_comments.dart';
import 'package:malak/features/home_features/home_pages/notifier/Provider/get_feed.dart';
import 'package:malak/features/home_features/home_pages/notifier/pagination_comment.dart';
import 'package:malak/features/home_features/home_pages/state/feed_state.dart';
import 'package:malak/core/service/auth_service.dart';
import 'package:malak/features/home_features/messages/notifier/pagination_group_chat.dart';
import 'package:malak/features/home_features/messages/notifier/pagination_single_chat.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
part 'feed_notifier.g.dart';

@riverpod
class FeedNotifier extends _$FeedNotifier {
  @override
  FutureOr<FeedState?> build() {
    return null;
  }

  Future<void> likeDislike(int feedId, int status) async {
    state = await AsyncValue.guard(() async {
      final result = await ref.watch(authServiceProvider).like(feedId, status);
      ref.invalidate(homeFeedNotifierProvider);
      ref.invalidate(getrDailyAffermationsProvider);
      // ref.invalidate(getFeedAndAffirmationProvider);
      // ref.invalidate(getFeedProvider);
      ref.invalidate(postCommentsProvider);
      ref.invalidate(postCommentNotifierProvider);
      return FeedState(feedState: FeedStateEvent.likeDislike, response: result);
    });
  }

  Future<void> comment(int feedId, String comment) async {
    state = AsyncLoading();
    state = await AsyncValue.guard(() async {
      final result = await ref.watch(authServiceProvider).comment(feedId, comment);
       ref.invalidate(homeFeedNotifierProvider);
      ref.invalidate(getrDailyAffermationsProvider);
      // ref.invalidate(getFeedAndAffirmationProvider);
      // ref.invalidate(getFeedProvider);
      ref.invalidate(postCommentsProvider);
       ref.invalidate(postCommentNotifierProvider);
      return FeedState(feedState: FeedStateEvent.likeDislike, response: result);
    });
  }
 Future<void> feedShare(String? text, String? audioFilePath) async {
    state = const AsyncLoading();
    await Future.delayed(Duration(seconds: 1));
    state = await AsyncValue.guard(() async {
      final updateResult = await ref
          .watch(authServiceProvider)
          .feedShare(text: text, audioFilePath: audioFilePath);
      return FeedState(feedState: FeedStateEvent.feedShare, response: updateResult);
    });
  }
  Future<void> share({bool? isChatOrGroup = false}) async {
    state = AsyncLoading();
    await Future.delayed(Duration(seconds: 1));
    state = await AsyncValue.guard(() async {
      var share = ref.watch(shareFormProvider);

      final result = await ref.watch(authServiceProvider).share(form: share);
      if (share.group_id != null) {
        if (isChatOrGroup == true) {
          ref.invalidate(GroupChatNotifierProvider(int.parse(share.group_id!), ));
        }
      } else {
        if (isChatOrGroup == true) {
          if (share.to_user_id != null) {
            ref.invalidate(singleChatNotifierProvider(share.to_user_id!,));
          }
        }
      }
      return FeedState(feedState: FeedStateEvent.sendMessage, response: result);
    });
  }
}
