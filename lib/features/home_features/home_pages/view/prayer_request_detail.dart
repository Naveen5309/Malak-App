import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:malak/core/utils/async_widget.dart';
import 'package:malak/core/utils/baseUrl.dart';
import 'package:malak/core/utils/colors.dart';
import 'package:malak/core/utils/navigation.dart';
import 'package:malak/core/utils/network_image.dart';
import 'package:intl/intl.dart';
import 'package:malak/features/home_features/home_pages/model/get_comments.dart';
import 'package:malak/features/home_features/home_pages/notifier/Provider/get_comments.dart';
import 'package:malak/features/home_features/home_pages/notifier/feed_notifier.dart';
import 'package:malak/features/home_features/home_pages/notifier/pagination_comment.dart';
import 'package:malak/features/home_features/messages/model/pagination_response.dart';
import 'package:timeago/timeago.dart' as timeago;

class PrayerRequestDetail extends ConsumerStatefulWidget {
  final bool showImage2;
  final bool showprogressBar;
  final dynamic feedIndex;
  final String? audioUrl;

  const PrayerRequestDetail({
    super.key,
    this.showImage2 = false,
    this.showprogressBar = false,
    required this.feedIndex,
    this.audioUrl,
  });
  @override
  ConsumerState<ConsumerStatefulWidget> createState() =>
      _PrayerRequestDetailState();
}

class _PrayerRequestDetailState extends ConsumerState<PrayerRequestDetail> {
  final TextEditingController _commentController = TextEditingController();
  late AudioPlayer _player;
  bool _isPlaying = false;
  bool _isLooping = false;
  bool _isLoading = false;
  Duration _current = Duration.zero;
  Duration _total = Duration.zero;
  final scrollController = ScrollController();
  @override
  void initState() {
    super.initState();
    scrollController.addListener(() {
      final homeFeed = ref.read(
        postCommentNotifierProvider(widget.feedIndex.id).notifier,
      );
      if (homeFeed.canLoadMore() &&
          scrollController.position.pixels >=
              scrollController.position.maxScrollExtent) {
        homeFeed.loadMore();
      }
    });
    final item = widget.feedIndex;
    isLiked = item.isLikedByUser ?? false;
    // totalLikes = item.totalLikes ?? 0;
    // isLiked = item.isLikedByUser ?? false;
    _player = AudioPlayer();

    if (widget.audioUrl != null && widget.audioUrl!.isNotEmpty) {
      final fullUrl = "${AppUrls.imageBaseUrl}${widget.audioUrl!}";
      _player.setSource(UrlSource(fullUrl));
    }

    _player.onPlayerStateChanged.listen((state) {
      if (mounted) {
        setState(() {
          _isPlaying = state == PlayerState.playing;
          if (state == PlayerState.playing ||
              state == PlayerState.paused ||
              state == PlayerState.stopped) {
            _isLoading = false;
          }
        });
      }
    });

    _player.onPositionChanged.listen((pos) {
      if (mounted) {
        setState(() {
          _current = pos;
        });
      }
    });

    _player.onDurationChanged.listen((dur) {
      if (mounted) {
        setState(() {
          _total = dur;
          _isLoading = false;
        });
      }
    });

    _player.onPlayerComplete.listen((_) {
      if (mounted) {
        if (_isLooping) {
          _player.seek(Duration.zero);
          _player.resume();
          setState(() {
            _current = Duration.zero;
          });
        } else {
          setState(() {
            _isPlaying = false;
            _current = Duration.zero;
          });
          _player.seek(Duration.zero);
        }
      }
    });
  }

  void _togglePlayPause() async {
    if (mounted) {
      if (_isPlaying) {
        await _player.pause();
      } else {
        setState(() {
          _isLoading = true;
        });

        try {
          final fullUrl = "${AppUrls.imageBaseUrl}${widget.audioUrl!}";
          await _player.play(UrlSource(fullUrl));
        } catch (e) {
          if (mounted) {
            setState(() {
              _isLoading = false;
            });
          }
          print('Error playing audio: $e');
        }
      }
    }
  }

  String formatDuration(Duration d) {
    final minutes = d.inMinutes.remainder(60);
    final seconds = d.inSeconds.remainder(60);
    return "${minutes.toString().padLeft(2, '0')}:${seconds.toString().padLeft(2, '0')}";
  }

  @override
  void dispose() {
    _player.dispose();
    super.dispose();
  }

  List<Map<String, String>> commentsData = [
    // {
    //   'image': 'assets/images/ic_image.png',
    //   'name': 'Eleanor Pena',
    //   'comment': 'Lorem Ipsum is simply dummy text of the printing typeset...🙌😄',
    // },
    // {
    //   'image': 'assets/images/ic_image.png',
    //   'name': 'John Smith',
    //   'comment': 'Amazing experience! Loved it. ❤️',
    // },
    // {
    //   'image': 'assets/images/ic_image.png',
    //   'name': 'Jane Doe',
    //   'comment': 'Thanks for sharing this! 🙏',
    // },
  ];

  bool isLiked = false;
  var totalLikes = 0;
  bool isCommenting = false;

  @override
  Widget build(BuildContext context) {
    final postComments = ref.watch(postCommentsProvider(widget.feedIndex.id));
    final commentPost = postComments.value;
    final item = widget.feedIndex;
    // final commentsList =
    //     commentPost?.comments?.where((e) => e.comment != null).toList();
    void toggleLike() {
      final wasLiked = item.isLikedByUser ?? false;

      setState(() {
        if (wasLiked) {
          item.totalLikes = (item.totalLikes ?? 0) - 1;
        } else {
          item.totalLikes = (item.totalLikes ?? 0) + 1;
        }
        item.isLikedByUser = !wasLiked;
      });

      ref
          .read(feedNotifierProvider.notifier)
          .likeDislike(item.id ?? 0, wasLiked ? 0 : 1);
    }

    // final feedState = ref.watch(feedNotifierProvider);
    // final isLoading = feedState is AsyncLoading;
    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
      },
      child: Material(
        child: Stack(
          children: [
            Scaffold(
              appBar: AppBar(
                leading: Padding(
                  padding: EdgeInsets.all(14),
                  child: InkWell(
                    onTap: () {
                      FocusScope.of(context).unfocus();
                      context.pop();
                    },
                    child: Image.asset(
                      'assets/images/ic_back_arrow.png',
                      height: 24.h,
                      width: 24.w,
                    ),
                  ),
                ),
                actions: [
                  Padding(
                    padding: const EdgeInsets.only(right: 24),
                    child:
                    // InkWell(
                    //   onTap: () async {
                    //     final RenderBox overlay =
                    //         Overlay.of(context).context.findRenderObject()
                    //             as RenderBox;
                    //     final RenderBox button =
                    //         context.findRenderObject() as RenderBox;
                    //     final Offset position = button.localToGlobal(
                    //       Offset.zero,
                    //       ancestor: overlay,
                    //     );
                    //     final Size overlaySize = overlay.size;
                    //     final Size buttonSize = button.size;
                    //     final selected = await showMenu(
                    //       context: context,
                    //       position: RelativeRect.fromLTRB(
                    //         position.dx + 5,
                    //         position.dy - buttonSize.height,
                    //         overlaySize.width - position.dx - buttonSize.width,
                    //         overlaySize.height -
                    //             position.dy -
                    //             buttonSize.height,
                    //       ),
                    //       color: Colors.white,
                    //       shape: RoundedRectangleBorder(
                    //         borderRadius: BorderRadius.circular(12.r),
                    //       ),
                    //       items: [
                    //         // PopupMenuItem(
                    //         //   value: 'block',
                    //         //   child: Text(
                    //         //     'Block',
                    //         //     style: TextStyle(
                    //         //       color: Colors.black,
                    //         //       fontSize: 16.sp,
                    //         //     ),
                    //         //   ),
                    //         // ),
                    //         // PopupMenuItem(
                    //         //   value: 'report',
                    //         //   child: Text(
                    //         //     'Report',
                    //         //     style: TextStyle(
                    //         //       color: Colors.black,
                    //         //       fontSize: 16.sp,
                    //         //     ),
                    //         //   ),
                    //         // ),
                    //       ],
                    //     );
                    //     if (selected == 'block') {
                    //     } else if (selected == 'report') {}
                    //   },
                    Image.asset(
                      'assets/images/ic_more.png',
                      height: 24.h,
                      width: 24.w,
                      color: MalakColors.primary,
                    ),
                    // ),
                  ),
                ],
              ),
              body: SingleChildScrollView(
                controller: scrollController,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 18),
                          child: Container(
                            width: 64.w,
                            height: 64.h,
                            decoration: const BoxDecoration(
                              shape: BoxShape.circle,
                            ),
                            clipBehavior: Clip.antiAlias,
                            child: Padding(
                              padding: const EdgeInsets.all(2.0),
                              child:
                                  item.user!.profilePicture != null
                                      ? NetworkImageWidget(
                                        cacheImages: true,
                                        imageUrl:
                                            "${AppUrls.imageBaseUrl}${item.user!.profilePicture}",
                                      )
                                      : Container(
                                        height: 55.h,
                                        width: 55.w,
                                        decoration: BoxDecoration(
                                          color: Colors.black,
                                          shape: BoxShape.circle,
                                        ),
                                        child: Padding(
                                          padding: const EdgeInsets.all(8.0),
                                          child: SvgPicture.asset(
                                            "assets/images/dummy_user.svg",
                                            height: 24.h,
                                            width: 24.w,
                                          ),
                                        ),
                                      ),
                            ),
                          ),
                        ),
                        10.horizontalSpace,
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              (item.user!.name ?? '').toString(),
                              style: TextStyle(
                                fontSize: 16.sp,
                                fontWeight: FontWeight.w700,
                                color: MalakColors.primary,
                              ),
                            ),
                            Row(
                              children: [
                                Text(
                                  timeago.format(
                                    item.createdAt ?? DateTime.now(),
                                  ),
                                  style: TextStyle(
                                    fontSize: 14.sp,
                                    fontWeight: FontWeight.w400,
                                    color: MalakColors.chatContainer,
                                  ),
                                ),
                                75.horizontalSpace,
                                Text(
                                  DateFormat(
                                    'd MMM, yyyy',
                                  ).format(item.createdAt ?? DateTime.now()),
                                  style: TextStyle(
                                    fontSize: 14.sp,
                                    fontWeight: FontWeight.w400,
                                    color: MalakColors.chatContainer,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ],
                    ),
                    20.verticalSpace,
                    if (widget.showImage2 == true)
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 24),
                        child: Container(
                          height: 216.h,
                          width: 328.w,
                          decoration: BoxDecoration(
                            color: MalakColors.primary,
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(20),
                            child: Stack(
                              alignment: Alignment.center,
                              children: [
                                Image.asset(
                                  'assets/images/ic_wing3.png',
                                  height: 170.h,
                                  width: 180.w,
                                ),
                                if (_isLoading) ...[
                                  SizedBox(
                                    height: 30,
                                    width: 30,
                                    child: CircularProgressIndicator(
                                      strokeWidth: 3,
                                      valueColor: AlwaysStoppedAnimation<Color>(
                                        MalakColors.white,
                                      ),
                                    ),
                                  ),
                                ] else ...[
                                  InkWell(
                                    onTap: _togglePlayPause,
                                    child: Image.asset(
                                      _isPlaying
                                          ? 'assets/images/ic_pause.png'
                                          : 'assets/images/ic_play.png',
                                      height: 56.h,
                                      width: 56.w,
                                    ),
                                  ),
                                ],
                              ],
                            ),
                          ),
                        ),
                      ),

                    10.verticalSpace,
                    if (widget.showprogressBar == true)
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 18),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Slider(
                              activeColor: MalakColors.textSecondary,
                              inactiveColor: MalakColors.textSecondary
                                  .withValues(alpha: 0.3),
                              value:
                                  _total.inSeconds > 0
                                      ? _current.inSeconds
                                          .clamp(0, _total.inSeconds)
                                          .toDouble()
                                      : 0.0,
                              max:
                                  _total.inSeconds > 0
                                      ? _total.inSeconds.toDouble()
                                      : 1.0,
                              onChanged: (value) {
                                _player.seek(Duration(seconds: value.round()));
                              },
                            ),
                            Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 24,
                              ),
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    formatDuration(_current),
                                    style: TextStyle(
                                      color: MalakColors.primary,
                                      fontSize: 12,
                                    ),
                                  ),
                                  Text(
                                    formatDuration(_total),
                                    style: TextStyle(
                                      color: MalakColors.primary,
                                      fontSize: 12,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            8.verticalSpace,
                          ],
                        ),
                      ),
                    if (widget.feedIndex.text != null &&
                        widget.feedIndex.text!.isNotEmpty) ...[
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 26),
                        child: Text(
                          maxLines: 4,
                          overflow: TextOverflow.ellipsis,
                          widget.feedIndex.text != null ? '${item.text}' : "",
                          style: TextStyle(
                            fontSize: 20.sp,
                            fontWeight: FontWeight.w400,
                            height: 1.30,
                            letterSpacing: -0.40,
                            color: MalakColors.primary,
                          ),
                        ),
                      ),
                    ],
                    16.verticalSpace,
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 24),
                      child: Row(
                        children: [
                          GestureDetector(
                            onTap: toggleLike,
                            child: Image.asset(
                              (item.isLikedByUser ?? false)
                                  ? 'assets/images/ic_like_2.png'
                                  : 'assets/images/ic_like.png',
                              height: 24.h,
                              width: 24.w,
                              color: MalakColors.primary,
                            ),
                          ),
                          6.horizontalSpace,
                          Text(
                            (commentPost?.totalLikes ?? 0).toString(),
                            style: TextStyle(
                              fontSize: 12.sp,
                              fontWeight: FontWeight.w400,
                              color: MalakColors.primary,
                            ),
                          ),
                          20.horizontalSpace,
                          Image.asset(
                            'assets/images/ic_comment.png',
                            height: 24.h,
                            width: 24.w,
                          ),
                          6.horizontalSpace,
                          Text(
                            (commentPost?.totalComments ?? 0).toString(),
                            style: TextStyle(
                              fontSize: 12.sp,
                              fontWeight: FontWeight.w400,
                              color: MalakColors.primary,
                            ),
                          ),
                          20.horizontalSpace,
                          // InkWell(
                          //   onTap: () => ShareHelper.sharedPressed(widget.feedIndex.text ?? '',widget.audioUrl??''),
                          //   child: Image.asset(
                          //     'assets/images/ic_share.png',
                          //     height: 24.h,
                          //     width: 24.w,
                          //   ),
                          // ),
                        ],
                      ),
                    ),
                    16.verticalSpace,
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 18),
                      child: Divider(
                        color: Color(0xFFE2E2E2),
                        thickness: 1,
                        height: 1,
                      ),
                    ),
                    24.verticalSpace,
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 18),
                      child: Text(
                        'COMMENTS',
                        style: TextStyle(
                          height: 0,
                          color: MalakColors.chatContainer,
                          fontSize: 16.sp,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                    ),
                    24.verticalSpace,
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 18),
                      child: PaginationWidgetB<
                        Comment,
                        PaginationResponse<Comment>
                      >(
                        value: ref.watch(
                          postCommentNotifierProvider(widget.feedIndex.id),
                        ),
                        itemBuilder: (int index, Comment comment) {
                          return Comments(
                            image: comment.user?.profilePicture,
                            name: comment.user?.name,
                            comment: comment.comment,
                          );
                        },
                        onLoadMore:
                            () =>
                                ref
                                    .read(
                                      postCommentNotifierProvider(
                                        widget.feedIndex.id,
                                      ).notifier,
                                    )
                                    .loadMore(),
                        canLoadMore:
                            () =>
                                ref
                                    .read(
                                      postCommentNotifierProvider(
                                        widget.feedIndex.id,
                                      ).notifier,
                                    )
                                    .canLoadMore(),
                        separator: 24.verticalSpace,
                        padding: EdgeInsets.only(top: 0),
                        scrollDirection: Axis.vertical,
                        emptyWidget: Center(
                          child: Text(
                            'No comments yet',
                            style: TextStyle(
                              fontSize: 16.sp,
                              fontWeight: FontWeight.w400,
                              color: MalakColors.primary,
                            ),
                          ),
                        ),
                      ),
                    ),

                    // commentPost == null
                    //     ? LoadingWidget()
                    //     : ListView.separated(
                    //       physics: NeverScrollableScrollPhysics(),
                    //       shrinkWrap: true,
                    //       itemCount: commentsList?.length ?? 0,
                    //       separatorBuilder:
                    //           (context, index) =>
                    //               Divider(color: Color(0xFFE2E2E2), thickness: 1, height: 1),
                    //       itemBuilder: (context, index) {
                    //         final comment = commentsList?[index];

                    //         return Padding(
                    //           padding: const EdgeInsets.symmetric(vertical: 20),
                    //           child: Comments(
                    //             image: comment?.user!.profilePicture,
                    //             name: comment?.user!.name,
                    //             comment: comment?.comment,
                    //           ),
                    //         );
                    //       },
                    //     ),
                    210.verticalSpace,
                  ],
                ),
              ),
              bottomSheet: Container(
                padding: const EdgeInsets.only(top: 16, bottom: 16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  boxShadow: [
                    BoxShadow(
                      color: MalakColors.primary.withValues(alpha: 0.1),
                      offset: Offset(0, -4),
                      blurRadius: 8,
                      spreadRadius: 1,
                    ),
                  ],
                ),
                child: BottomAppBar(
                  child: TextField(
                    controller: _commentController,
                    style: TextStyle(
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w600,
                      color: MalakColors.primary,
                    ),
                    cursorColor: MalakColors.primary,
                    maxLines: 1,
                    decoration: InputDecoration(
                      fillColor: MalakColors.filledColor,
                      filled: true,
                      hintText: 'Add Your Comment...',
                      hintStyle: TextStyle(
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w600,
                        color: Color(0xFFAAC4CC),
                      ),
                      border: InputBorder.none,
                      suffixIcon: GestureDetector(
                        onTap: () {
                          final newComment = _commentController.text.trim();
                          if (newComment.isNotEmpty) {
                            setState(() {
                              ref
                                  .read(feedNotifierProvider.notifier)
                                  .comment(widget.feedIndex.id, newComment);
                              _commentController.clear();
                            });
                            FocusScope.of(context).unfocus();
                          }
                        },
                        child: Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Image.asset(
                            'assets/images/ic_send.png',
                            height: 48.h,
                            width: 48.w,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
            // if (isLoading) ...[
            //   Positioned.fill(
            //     child: Container(
            //       color: Colors.black.withValues(alpha: 0.2),
            //       child: BackdropFilter(
            //         filter: ImageFilter.blur(sigmaX: 3, sigmaY: 3),
            //         child: Padding(
            //           padding: const EdgeInsets.symmetric(
            //             vertical: 55,
            //             horizontal: 44,
            //           ),
            //           child: LoadingWidget(),
            //         ),
            //       ),
            //     ),
            //   ),
            // ],
          ],
        ),
      ),
    );
  }
}

class Comments extends StatefulWidget {
  final String? image;
  final String? name;
  final String? comment;
  const Comments({super.key, this.image, this.name, this.comment});

  @override
  State<Comments> createState() => _CommentsState();
}

class _CommentsState extends State<Comments> {
  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 40.w,
          height: 40.h,
          decoration: const BoxDecoration(shape: BoxShape.circle),
          clipBehavior: Clip.antiAlias,
          child: Padding(
            padding: const EdgeInsets.all(2.0),
            child:
                (widget.image != null)
                    ? NetworkImageWidget(
                      cacheImages: true,
                      imageUrl: "${AppUrls.imageBaseUrl}${widget.image}",
                    )
                    : Container(
                      height: 48.h,
                      width: 48.w,
                      decoration: BoxDecoration(
                        color: Colors.black,
                        shape: BoxShape.circle,
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: SvgPicture.asset(
                          "assets/images/dummy_user.svg",
                          height: 24.h,
                          width: 24.w,
                        ),
                      ),
                    ),
          ),
        ),
        // Container(
        //   decoration: BoxDecoration(color: Colors.black, shape: BoxShape.circle),
        //   child: Padding(
        //     padding: const EdgeInsets.all(5.0),
        //     child: SvgPicture.asset(widget.image!, height: 24.h, width: 24.w),
        //   ),
        // ),
        // Image.asset(widget.image!, height: 40.h, width: 40.w),
        10.horizontalSpace,
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                widget.name ?? '',
                style: TextStyle(
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w700,
                  color: MalakColors.primary,
                ),
              ),
              1.verticalSpace,
              Text(
                widget.comment ?? '',
                maxLines: 3,
                style: TextStyle(
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w400,
                  color: MalakColors.black,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
