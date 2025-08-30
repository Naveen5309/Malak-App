// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:malak/features/home_features/model/get_feed.dart';
// import 'package:malak/service/auth_service.dart';
// import 'package:riverpod_annotation/riverpod_annotation.dart';
// part 'get_feed.g.dart';

// @riverpod
// FutureOr<GetFeed> getFeed(Ref ref) async {
//   final feed = await ref.read(authServiceProvider).getFeed();
//   return feed;
// }
import 'package:malak/core/service/auth_service.dart';
import 'package:malak/features/home_features/home_pages/model/daily_affirmations.dart';
import 'package:malak/features/home_features/home_pages/model/get_feed.dart';
import 'package:malak/features/home_features/messages/model/pagination_response.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
part 'get_feed.g.dart';

// @riverpod
// FutureOr<CombinedFeed> getFeedAndAffirmation(Ref ref) async {
//   final feed = await ref.read(authServiceProvider).getFeed();
//   final affirmation = await ref.read(authServiceProvider).getDailyAffirmation();
//   return CombinedFeed(feed: feed, affirmation: affirmation);
// }

@riverpod
class HomeFeedNotifier extends _$HomeFeedNotifier {
  @override
  FutureOr<PaginationResponse<Feed>> build() {
    return _loadData();
  }

  Future<PaginationResponse<Feed>> _loadData() async {
    final feed = await ref.read(authServiceProvider).getFeed();

    return feed;
  }



  Future<void> loadMore({int? page}) async {
    try {
      final paginationResponse = state.valueOrNull;
      if (paginationResponse != null && !paginationResponse.isCompleted && canLoadMore()) {
        state = const AsyncLoading<PaginationResponse<Feed>>().copyWithPrevious(state);
        final currentPage = paginationResponse.currentPage;
        final response = await await ref.read(authServiceProvider).getFeed(page: currentPage+1);;
        state = AsyncData(
          PaginationResponse(
            currentPage: response.currentPage,
            totalPages: response.totalPages,
            data: [...paginationResponse.data, ...response.data],
          ),
        );
      }
    } catch (e, st) {
      state = AsyncError<PaginationResponse<Feed>>(e, st).copyWithPrevious(state);
    }
  }



   bool canLoadMore() {
    if (state.isLoading) return false;
    if (!state.hasValue) return false;
    if (state.requireValue.isCompleted) return false;
    return true;
  }
}

class HomeFeed extends PaginationResponse<Feed> {
  final List<DailyAffirmation>? affirmation;

  HomeFeed({
    this.affirmation,
    required super.currentPage,
    required super.totalPages,
    required super.data,
  });
}
