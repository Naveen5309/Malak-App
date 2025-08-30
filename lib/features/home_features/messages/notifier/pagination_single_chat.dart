import 'package:malak/core/service/auth_service.dart';
import 'package:malak/features/home_features/messages/model/get_user_model.dart';
import 'package:malak/features/home_features/messages/model/pagination_response.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
part 'pagination_single_chat.g.dart';

@riverpod
class SingleChatNotifier extends _$SingleChatNotifier {
  int userId = 1;
  int? currentPage;
  List<User> allMessages = [];

  @override
  FutureOr<PaginationResponse<User>> build(int userId) {
    this.userId = userId;
    currentPage = 1;
    return _loadData(page: currentPage!);
  }

  Future<PaginationResponse<User>> _loadData({int page = 1}) async {
    final response = await ref
        .read(authServiceProvider)
        .SingleChats(userId, 0, pages: page);

    // Don't reverse here since we'll handle order in the widget with reverse: true
    if (page == 1) {
      allMessages = response.data;
    } else {
      // For pagination, newer messages (from new pages) should be added at the end
      // since reverse: true will show them at the top
      allMessages = [...allMessages, ...response.data];
    }

    return PaginationResponse<User>(
      currentPage: response.currentPage,
      totalPages: response.totalPages,
      data: allMessages,
    );
  }

  Future<void> loadMore() async {
    final currentState = state.valueOrNull;

    if (!canLoadMore()) return;

    try {
      state = const AsyncLoading<PaginationResponse<User>>().copyWithPrevious(
        state,
      );

      final nextPage = (currentState?.currentPage ?? 1) + 1;

      final response = await ref
          .read(authServiceProvider)
          .SingleChats(userId, 0, pages: nextPage);

      // Add new page data to the end of existing data
      final updatedData = [...currentState!.data, ...response.data];

      currentPage = response.currentPage;
      allMessages = updatedData;

      state = AsyncData(
        PaginationResponse<User>(
          currentPage: response.currentPage,
          totalPages: response.totalPages,
          data: updatedData,
        ),
      );
    } catch (e, st) {
      state = AsyncError<PaginationResponse<User>>(
        e,
        st,
      ).copyWithPrevious(state);
    }
  }

  bool canLoadMore() {
    if (state.isLoading) return false;
    if (!state.hasValue) return false;
    final value = state.requireValue;
    return value.currentPage < value.totalPages;
  }
}