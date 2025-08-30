import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';
import 'package:malak/core/utils/async_widget.dart';
import 'package:malak/features/home_features/messages/model/pagination_response.dart';

class PaginationWidget<T> extends StatefulWidget {
  final AsyncValue<PaginationResponse<T>> value;
  final Widget? Function(int, T) itemBuilder;
  final Widget separator;
  final ScrollController? scrollController;
  final VoidCallback onLoadMore;
  final VoidCallback? retry;
  final bool Function() canLoadMore;
  final Axis scrollDirection;
  final EdgeInsets? padding;
  final Widget emptyWidget;

  const PaginationWidget({
    super.key,
    required this.value,
    required this.itemBuilder,
    required this.onLoadMore,
    required this.separator,
    required this.emptyWidget,
    required this.canLoadMore,
    this.padding,
    this.scrollDirection = Axis.vertical,
    this.scrollController,
    this.retry,
  });

  @override
  State<PaginationWidget<T>> createState() => _PaginationWidgetState<T>();
}

class _PaginationWidgetState<T> extends State<PaginationWidget<T>> {
  late ScrollController scrollController;

  @override
  void initState() {
    super.initState();
    scrollController = widget.scrollController ?? ScrollController();
    scrollController.addListener(() {
      if (widget.canLoadMore() &&
          scrollController.position.pixels >= scrollController.position.maxScrollExtent) {
        widget.onLoadMore.call();
      }
    });
  }

  @override
  void dispose() {
    scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AsyncWidget(
      skipError: true,
      onRetry: widget.retry,
      value: widget.value,
      data: (list) {
        if (list.data.isEmpty) {
          return widget.emptyWidget;
        }
        return AnimatedSwitcher(
          duration: const Duration(milliseconds: 250),
          child: ListView.separated(
            padding: widget.padding,
            scrollDirection: widget.scrollDirection,
            controller: scrollController,
            itemCount:
                list.data.length + (widget.value.isRefreshing || widget.value.hasError ? 1 : 0),
            itemBuilder: (context, index) {
              if (index != list.data.length) {
                return widget.itemBuilder(index, list.data[index]);
              } else {
                if (widget.value.isRefreshing) {
                  return Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Text("Please wait"),
                      8.horizontalSpace,
                      Center(
                        child: LoadingAnimationWidget.twistingDots(
                          size: 30,
                          rightDotColor: Colors.white,
                          leftDotColor: Theme.of(context).colorScheme.primary,
                        ),
                      ),
                    ],
                  );
                } else if (widget.value.hasError) {
                  return Container(
                    margin: const EdgeInsets.only(bottom: 24.0),
                    padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
                    width: MediaQuery.sizeOf(context).width,
                    decoration: BoxDecoration(
                      border: Border.all(
                        color: Colors.white.withValues(alpha:  0.5),
                      ),
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          child: Text(
                            widget.value.error.toString(),
                            maxLines: 2,
                          ),
                        ),
                        8.horizontalSpace,
                        OutlinedButton(
                          onPressed: widget.onLoadMore,
                          child: const Text(
                            "Retry",
                            style: TextStyle(color: Colors.white),
                          ),
                        ),
                      ],
                    ),
                  );
                } else {
                  return const SizedBox.shrink();
                }
              }
            },
            separatorBuilder: (BuildContext context, int index) {
              return widget.separator;
            },
          ),
        );
      },
    );
  }
}

class PaginationWidgetB<E, T extends PaginationResponse<E>> extends StatefulWidget {
  final AsyncValue<T> value;
  final Widget? Function(int, E) itemBuilder;
  final Widget separator;
  final ScrollController? scrollController;
  final VoidCallback onLoadMore;
  final VoidCallback? retry;
  final bool Function() canLoadMore;
  final Axis scrollDirection;
  final EdgeInsets? padding;
  final Widget emptyWidget;

  const PaginationWidgetB({
    super.key,
    required this.value,
    required this.itemBuilder,
    required this.onLoadMore,
    required this.separator,
    required this.emptyWidget,
    required this.canLoadMore,
    this.padding,
    this.scrollDirection = Axis.vertical,
    this.scrollController,
    this.retry,
  });

  @override
  State<PaginationWidgetB<E, T>> createState() => _PaginationWidgetStateB<E, T>();
}

class _PaginationWidgetStateB<E, T extends PaginationResponse<E>>
    extends State<PaginationWidgetB<E, T>> {
  late ScrollController scrollController;

  @override
  void initState() {
    super.initState();
    scrollController = widget.scrollController ?? ScrollController();
    scrollController.addListener(() {
      if (widget.canLoadMore() &&
          scrollController.position.pixels >= scrollController.position.maxScrollExtent) {
        widget.onLoadMore.call();
      }
    });
  }

  @override
  void dispose() {
    scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AsyncWidget(
      skipError: true,
      onRetry: widget.retry,
      value: widget.value,
      data: (list) {
        if (list.data.isEmpty) {
          return widget.emptyWidget;
        }
        return AnimatedSwitcher(
          duration: const Duration(milliseconds: 250),
          child: ListView.separated(
            padding: widget.padding,
            scrollDirection: widget.scrollDirection,
            controller: scrollController,
            itemCount:
                list.data.length + (widget.value.isRefreshing || widget.value.hasError ? 1 : 0),
            itemBuilder: (context, index) {
              if (index != list.data.length) {
                return widget.itemBuilder(index, list.data[index]);
              } else {
                if (widget.value.isRefreshing) {
                  return Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Text("Please wait"),
                      8.horizontalSpace,
                      Center(
                        child: LoadingAnimationWidget.twistingDots(
                          size: 30,
                          rightDotColor: Colors.white,
                          leftDotColor: Theme.of(context).colorScheme.primary,
                        ),
                      ),
                    ],
                  );
                } else if (widget.value.hasError) {
                  return Container(
                    margin: const EdgeInsets.only(bottom: 24.0),
                    padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
                    width: MediaQuery.sizeOf(context).width,
                    decoration: BoxDecoration(
                      border: Border.all(
                        color: Colors.white.withValues(alpha: 0.5),
                      ),
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          child: Text(
                            widget.value.error.toString(),
                            maxLines: 2,
                          ),
                        ),
                        8.horizontalSpace,
                        OutlinedButton(
                          onPressed: widget.onLoadMore,
                          child: const Text(
                            "Retry",
                            style: TextStyle(color: Colors.white),
                          ),
                        ),
                      ],
                    ),
                  );
                } else {
                  return const SizedBox.shrink();
                }
              }
            },
            separatorBuilder: (BuildContext context, int index) {
              return widget.separator;
            },
          ),
        );
      },
    );
  }
}






