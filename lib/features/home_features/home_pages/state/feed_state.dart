import 'package:freezed_annotation/freezed_annotation.dart';
part 'feed_state.freezed.dart';

@freezed
abstract class FeedState with _$FeedState {
  const factory FeedState({required FeedStateEvent feedState, String? response}) = _FeedState;
}

enum FeedStateEvent { likeDislike, postComment, sendMessage, feedShare }
