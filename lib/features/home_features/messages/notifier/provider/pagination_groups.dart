
import 'package:malak/core/service/auth_service.dart';
import 'package:malak/features/home_features/messages/model/get_group_chats.dart';
import 'package:malak/features/home_features/messages/model/pagination_response.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
  part 'pagination_groups.g.dart';
@riverpod
class GetAllGroupsNotifier extends _$GetAllGroupsNotifier {
  @override
  FutureOr<PaginationResponse<Groups>> build() {
    return _loadData();
  }

  Future<PaginationResponse<Groups>> _loadData() async {
    final feed = await ref.read(authServiceProvider).getAllGroups();

    return feed;
  }



  Future<void> loadMore({int? page}) async {
    try {
      final paginationResponse = state.valueOrNull;
      if (paginationResponse != null && !paginationResponse.isCompleted && canLoadMore()) {
        state = const AsyncLoading<PaginationResponse<Groups>>().copyWithPrevious(state);
        final currentPage = paginationResponse.currentPage;
        final response = await await ref.read(authServiceProvider).getAllGroups(page: currentPage+1);;
        state = AsyncData(
          PaginationResponse(
            currentPage: response.currentPage,
            totalPages: response.totalPages,
            data: [...paginationResponse.data, ...response.data],
          ),
        );
      }
    } catch (e, st) {
      state = AsyncError<PaginationResponse<Groups>>(e, st).copyWithPrevious(state);
    }
  }



   bool canLoadMore() {
    if (state.isLoading) return false;
    if (!state.hasValue) return false;
    if (state.requireValue.isCompleted) return false;
    return true;
  }
}


