import 'package:malak/core/service/auth_service.dart';
import 'package:malak/features/home_features/home_pages/model/get_comments.dart';
import 'package:malak/features/home_features/messages/model/pagination_response.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
  part 'pagination_comment.g.dart';
@riverpod
class PostCommentNotifier extends _$PostCommentNotifier {
  int? _feedId;
  int?currentPage;
  @override
  FutureOr<PaginationResponse<Comment>> build(int feedId) {
    _feedId = feedId;
    return _loadData(page: (currentPage??1));
  }

  Future<PaginationResponse<Comment>> _loadData({int page = 1}) async {
    final response = await ref.read(authServiceProvider).postComment(_feedId!, page: page);

    final comments = response.data.first.comments ?? [];

    return PaginationResponse<Comment>(
      currentPage: response.currentPage ,
      totalPages: response.totalPages ,
      data: comments,
    );
  }

  Future<void> loadMore() async {
    final currentState = state.valueOrNull;

    if (!canLoadMore()) return;

    try {
      state = const AsyncLoading<PaginationResponse<Comment>>().copyWithPrevious(state);

      final nextPage = (currentState?.currentPage ?? 1) + 1;

      final response = await ref.read(authServiceProvider).postComment(_feedId!, page: nextPage);

      // final newComments = response.data.first.comments ?? [];

      state = AsyncData(
        PaginationResponse<Comment>(
          currentPage: response.currentPage ,
          totalPages: response.totalPages,
          data: [...currentState!.data, ...(response.data.first.comments ?? [])],
        ),
      );
    } catch (e, st) {
      state = AsyncError<PaginationResponse<Comment>>(e, st).copyWithPrevious(state);
    }
  }

  bool canLoadMore() {
    if (state.isLoading) return false;
    if (!state.hasValue) return false;
    final value = state.requireValue;
    return value.currentPage < value.totalPages;
  }
}


// import 'package:malak/core/service/auth_service.dart';
// import 'package:malak/features/home_features/home_pages/model/get_comments.dart';
// import 'package:malak/features/home_features/messages/model/pagination_response.dart';
// import 'package:riverpod_annotation/riverpod_annotation.dart';

// part 'pagination_comment.g.dart';

// @riverpod
// class PostCommentsNotifier extends _$PostCommentsNotifier {
//   @override
//   FutureOr<PaginationResponse<GetComments>> build(int feedId) {
//     return _loadComments(feedId);
//   }

//   Future<PaginationResponse<GetComments>> _loadComments(int feedId) async {
//     final response = await ref.read(authServiceProvider).postComments(feedId);

//     return PaginationResponse<GetComments>(
//       currentPage: response.pagination?.currentPage ?? 1,
//       totalPages: response.pagination?.lastPage ?? 1,
//       data: [response],
//     );
//   }

//   Future<void> loadMore({required int feedId}) async {
//     final currentState = state.valueOrNull;
//     if (currentState == null || !canLoadMore()) return;

//     try {
//       state = const AsyncLoading<PaginationResponse<GetComments>>()
//           .copyWithPrevious(state);

//       final nextPage = currentState.currentPage + 1;

//       final response = await ref.read(authServiceProvider).postComment(
//             feedId,
//             page: nextPage,
//           );

//       final newComments = response;

//       state = AsyncData(
//         PaginationResponse<GetComments>(
//           currentPage: response.currentPage ?? 1,
//           totalPages: response.totalPages ?? 1,
//           data: [...currentState.data, ...newComments.data],
//         ),
//       );
//     } catch (e, st) {
//       state =
//           AsyncError<PaginationResponse<GetComments>>(e, st).copyWithPrevious(state);
//     }
//   }

//   bool canLoadMore() {
//     if (state.isLoading) return false;
//     if (!state.hasValue) return false;

//     final current = state.requireValue;
//     return current.currentPage < current.totalPages;
//   }
// }
