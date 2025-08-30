import 'package:malak/core/service/auth_service.dart';
import 'package:malak/features/home_features/messages/model/get_messages.dart';
import 'package:malak/features/home_features/messages/model/pagination_response.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
part 'pagination_group_chat.g.dart';

@riverpod
class GroupChatNotifier extends _$GroupChatNotifier {
  int groupId = 1;
  int? currentPage;
  List<Messages> allMessages = [];

  @override
  FutureOr<PaginationResponse<Messages>> build(int groupId) {
    this.groupId = groupId;
    currentPage = 1;
    return _loadData(page: currentPage!);
  }

  Future<PaginationResponse<Messages>> _loadData({int page = 1}) async {
    final response = await ref
        .read(authServiceProvider)
        .getGroupMessages(groupId, 1, pages: page);

    if (page == 1) {
      allMessages = response.data;
    } else {
      allMessages = [...allMessages, ...response.data];
    }

    return PaginationResponse<Messages>(
      currentPage: response.currentPage,
      totalPages: response.totalPages,
      data: allMessages,
    );
  }

  Future<void> loadMore() async {
    final currentState = state.valueOrNull;

    if (!canLoadMore()) return;

    try {
      state = const AsyncLoading<PaginationResponse<Messages>>()
          .copyWithPrevious(state);

      final nextPage = (currentState?.currentPage ?? 1) + 1;

      final response = await ref
          .read(authServiceProvider)
          .getGroupMessages(groupId, 1, pages: nextPage);
      final updatedData = [...currentState!.data, ...response.data];

      currentPage = response.currentPage;
      allMessages = updatedData;

      state = AsyncData(
        PaginationResponse<Messages>(
          currentPage: response.currentPage,
          totalPages: response.totalPages,
          data: updatedData,
        ),
      );
    } catch (e, st) {
      state = AsyncError<PaginationResponse<Messages>>(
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
