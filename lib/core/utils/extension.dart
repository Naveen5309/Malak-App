import 'dart:async';
import 'dart:ui';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:malak/features/home_features/messages/model/pagination_response.dart';

class FontVariations extends FontVariation {
  FontVariations._(super.axis, super.value);

  static List<FontVariations> get w600 => [FontVariations._("wght", 600)];
  static List<FontVariations> get w500 => [FontVariations._("wght", 500)];
  static List<FontVariations> get w700 => [FontVariations._("wght", 700)];
  static List<FontVariations> get w800 => [FontVariations._("wght", 800)];
  static List<FontVariations> get w400 => [FontVariations._("wght", 400)];
  static List<FontVariations> get w300 => [FontVariations._("wght", 300)];
}
mixin PaginationMixin<E, T extends PaginationResponse<E>> on AutoDisposeAsyncNotifier<T> {
  FutureOr<T> loadData({T? prevState});

  Future<void> loadMore() async {
    final oldState = state.valueOrNull;
    if (oldState?.isCompleted ?? false) return;
    state = AsyncLoading<T>().copyWithPrevious(state);
    state = await AsyncValue.guard<T>(() async {
      final prevState = oldState!.copyWith(currentPage: oldState.currentPage + 1);
      final res = await loadData(prevState: prevState as T);
      res.data.insertAll(0, state.requireValue.data);
      return res;
    });
  }

  bool canLoadMore() {
    if (state.isLoading) return false;
    if (!state.hasValue) return false;
    if (state.requireValue.isCompleted) return false;
    return true;
  }
}
