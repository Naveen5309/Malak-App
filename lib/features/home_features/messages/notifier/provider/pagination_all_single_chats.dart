
import 'package:malak/core/service/auth_service.dart';
import 'package:malak/features/home_features/messages/model/get_single_chat_messages.dart';
import 'package:malak/features/home_features/messages/model/pagination_response.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
 part 'pagination_all_single_chats.g.dart';
@riverpod
class GetAllSingleChatsNotifier extends _$GetAllSingleChatsNotifier {
  @override
  FutureOr<PaginationResponse<Info>> build() {
    return _loadData();
  }

  Future<PaginationResponse<Info>> _loadData() async {
    final chat = await ref.read(authServiceProvider).getAllSingleChats();
    return chat;
  }

  Future<void> loadMore({int? page}) async {
    try {
      final paginationResponse = state.valueOrNull;
      if (paginationResponse != null && !paginationResponse.isCompleted && canLoadMore()) {
        state = const AsyncLoading<PaginationResponse<Info>>().copyWithPrevious(state);
        final currentPage = paginationResponse.currentPage;
        final response = await await ref.read(authServiceProvider).getAllSingleChats(page: currentPage+1);;
        state = AsyncData(
          PaginationResponse(
            currentPage: response.currentPage,
            totalPages: response.totalPages,
            data: [...paginationResponse.data, ...response.data],
          ),
        );
      }
    } catch (e, st) {
      state = AsyncError<PaginationResponse<Info>>(e, st).copyWithPrevious(state);
    }
  }



   bool canLoadMore() {
    if (state.isLoading) return false;
    if (!state.hasValue) return false;
    if (state.requireValue.isCompleted) return false;
    return true;
  }
}


