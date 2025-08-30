import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:malak/core/service/auth_service.dart';
import 'package:malak/features/home_features/home_pages/model/get_comments.dart';
import 'package:malak/features/home_features/home_pages/notifier/pagination_comment.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
  part 'get_comments.g.dart';
@riverpod
FutureOr<GetComments> postComments(Ref ref, int feedId) async {
  final result = await ref.read(authServiceProvider).postComments(feedId);
   ref.invalidate(postCommentNotifierProvider);
  // ref.invalidate(postCommentsProvider);
  return result;
}
