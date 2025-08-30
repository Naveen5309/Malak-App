import 'package:malak/features/home_features/home_pages/model/get_feed.dart';

class PaginatedFeedState {
  final List<Feed> feeds;
  final bool isLoading;
  final bool hasMore;
  final int currentPage;
  final String? error;

  PaginatedFeedState({
    this.feeds = const [],
    this.isLoading = false,
    this.hasMore = true,
    this.currentPage = 1,
    this.error,
  });

  PaginatedFeedState copyWith({
    List<Feed>? feeds,
    bool? isLoading,
    bool? hasMore,
    int? currentPage,
    String? error,
  }) {
    return PaginatedFeedState(
      feeds: feeds ?? this.feeds,
      isLoading: isLoading ?? this.isLoading,
      hasMore: hasMore ?? this.hasMore,
      currentPage: currentPage ?? this.currentPage,
      error: error ?? this.error,
    );
  }
}
