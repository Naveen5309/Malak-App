import 'dart:convert';
import 'package:emoji_picker_flutter/emoji_picker_flutter.dart';
import 'package:flutter/material.dart';
import 'package:flutter_chat_reactions/flutter_chat_reactions.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:malak/core/utils/async_widget.dart';
import 'package:malak/core/utils/audio_player_wave.dart';
import 'package:malak/core/utils/baseUrl.dart';
import 'package:malak/core/utils/colors.dart';
import 'package:malak/core/utils/navigation.dart';
import 'package:malak/core/utils/network_image.dart';
import 'package:malak/core/utils/shimmer_widget.dart';
import 'package:malak/core/utils/timeago.dart';
import 'package:malak/features/home_features/messages/model/get_messages.dart';
import 'package:malak/features/home_features/messages/model/pagination_response.dart';
import 'package:malak/features/home_features/messages/notifier/chat_notifier.dart';
import 'package:malak/features/home_features/home_pages/notifier/feed_notifier.dart';
import 'package:malak/features/home_features/home_pages/view/bottombar.dart';
import 'package:malak/features/home_features/messages/notifier/pagination_group_chat.dart';
import 'package:malak/features/home_features/messages/notifier/provider/pagination_all_single_chats.dart';
import 'package:malak/features/home_features/messages/notifier/provider/pagination_groups.dart';
import 'package:malak/features/home_features/messages/state/chat_state.dart';
import 'package:malak/features/home_features/messages/view/group_detail.dart';
import 'package:malak/features/home_features/messages/view/recording_pop_up.dart';
import 'package:malak/features/home_features/messages/notifier/provider/get_message.dart';
import 'package:malak/features/home_features/messages/notifier/provider/group_details.dart';
import 'package:malak/features/home_features/contacts/notifier/provider/sharing_provider.dart';
import 'package:malak/features/home_features/home_pages/state/feed_state.dart';
import 'package:malak/core/service/local_storage_service.dart';
import 'package:timeago/timeago.dart' as timeago;

class ChatDetailPage extends ConsumerStatefulWidget {
  final bool? newGroup;
  final String? groupId;
  ChatDetailPage({super.key, this.newGroup = false, this.groupId});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _ChatDetailPageState();
}

class _ChatDetailPageState extends ConsumerState<ChatDetailPage> {
  final FocusNode _focusNode = FocusNode();
  bool _showEmojiPicker = false;
  final scrollController = ScrollController();
  @override
  void dispose() {
    super.dispose();
    _focusNode.dispose();
    _controller.dispose();
  }

  void _addReactionToMessage(int messageId, String reaction) {
    ref
        .read(chatNotifierProvider.notifier)
        .messageReaction(messageId, reaction);
  }

  void _showEmojiPickers(messageId, int reverseIndex) {
    showModalBottomSheet(
      context: context,
      builder: (context) {
        return SizedBox(
          height: 310,
          child: EmojiPicker(
            onEmojiSelected: (category, emoji) {
              final userDetail =
                  ref.watch(localStorageServiceProvider).getUserDetails();
              final currentUserId = userDetail?.id;
              MessageReaction? userReaction;

              for (final r in messageId.messageReactions!) {
                if (r.reaction == emoji.emoji && r.userId == currentUserId) {
                  userReaction = r;
                  break;
                }
              }

              if (userReaction != null) {
                ref
                    .read(chatNotifierProvider.notifier)
                    .removeMessageReaction(messageId.id ?? 0);
              } else {
                _addReactionToMessage(messageId.id, emoji.emoji);
              }
              // _addReactionToMessage(messageId ?? 0, emoji.emoji);
              ref.invalidate(
                GroupChatNotifierProvider(int.parse(widget.groupId!)),
              );
              Navigator.pop(context);
              // setState(() {
              //   // _localReactions[reverseIndex] = emoji.emoji;

              // });

              // _addReactionToMessage(messageId??0, emoji.emoji);
            },
          ),
        );
      },
    );
  }
 void _scrollToBottom() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (scrollController.hasClients) {
        scrollController.animateTo(
          0.0, // Since reverse: true, 0.0 is the bottom
          duration: Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      }
    });
  }
  bool? isFocused;
  // Map<int, String> _localReactions = {};
  @override
  void initState() {
    super.initState();
    scrollController.addListener(() {
      final homeFeed = ref.read(
        GroupChatNotifierProvider(int.parse(widget.groupId!)).notifier,
      );
      if (homeFeed.canLoadMore() &&
          scrollController.position.pixels >=
              scrollController.position.maxScrollExtent) {
        homeFeed.loadMore();
      }
    });
    _focusNode.addListener(() {
      if (_focusNode.hasFocus && _showEmojiPicker) {
        setState(() {
          _showEmojiPicker = false;
        });
      }
    });
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.listenManual(feedNotifierProvider, (previous, next) {
        if (!mounted) return;
        final notifier = ref.read(shareFormProvider.notifier);
        switch (next) {
          case AsyncData<FeedState?> data when data.value != null:
            final feedData = data.value;
            if (feedData?.feedState == FeedStateEvent.sendMessage) {
              notifier.resetForm();
              _scrollToBottom();
            }
          case AsyncError error:
            Fluttertoast.showToast(
              msg: error.error.toString(),
              backgroundColor: Colors.red,
              textColor: Colors.white,
              toastLength: Toast.LENGTH_LONG,
            );
            break;
        }
        ;
      });
    });
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.listenManual(chatNotifierProvider, (previous, next) {
        if (!mounted) return;
        switch (next) {
          case AsyncData<ChatState?> data when data.value != null:
            final ChatState = data.value;
            if (ChatState?.chatState == ChatStateEvent.messageReaction) {
              ref.invalidate(
                GroupChatNotifierProvider(int.parse(widget.groupId!)),
              );
              // ref.invalidate(getMessagesProvider(widget.groupId, 1));
            }
            if (ChatState?.chatState == ChatStateEvent.removeReaction) {
              ref.invalidate(
                GroupChatNotifierProvider(int.parse(widget.groupId!)),
              );
              // ref.invalidate(getMessagesProvider(widget.groupId, 1));
            }
          case AsyncError error:
            Fluttertoast.showToast(
              msg: error.error.toString(),
              backgroundColor: Colors.red,
              textColor: Colors.white,
              toastLength: Toast.LENGTH_LONG,
            );
            break;
        }
        ;
      });
    });
  }

  final TextEditingController _controller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final notifier = ref.read(shareFormProvider.notifier);
    final userDetail = ref.watch(localStorageServiceProvider).getUserDetails();
    final isGroupMessage;
    final groupDetail = ref.watch(
      groupDetailsProvider(widget.groupId.toString()),
    );
    if (widget.groupId != null) {
      isGroupMessage = 1;
    } else {
      isGroupMessage = 0;
    }
    ref
        .read(chatNotifierProvider.notifier)
        .markAsGroupRead(int.parse(widget.groupId!), 1);
    // final message = ref.watch(
    //   getMessagesProvider(widget.groupId!, isGroupMessage),
    // );
    String groupName = '';
    String memberCount = '';
    String profilePicture = '';
    groupDetail.when(
      data: (data) {
        if (data.group != null) {
          groupName = data.group!.name ?? '';
          memberCount = data.group!.memberCount?.toString() ?? '';
          profilePicture = data.group!.profilePicture ?? '';
        }
      },
      loading: () {},
      error: (error, stackTrace) {
        print('Error loading group details: $error');
      },
    );
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) {
        if (didPop) return;
        (widget.newGroup ?? false)
            ? context.navigateAndReplace(BottomBar(initialIndex: 2))
            : context.pop();
        ref.invalidate(getAllGroupsNotifierProvider);
        ref.invalidate(getAllSingleChatsNotifierProvider);
        // ref.invalidate(getGroupChatsProvider);
        // ref.invalidate(getSingleChatMessageProvider);
        ref.invalidate(localStorageServiceProvider);
      },
      child: GestureDetector(
        onTap: () => FocusScope.of(context).unfocus(),
        child: Scaffold(
          appBar: AppBar(
            automaticallyImplyLeading: false,
            leading: Padding(
              padding: EdgeInsets.only(left: 24),
              child: GestureDetector(
                onTap: () {
                  ref.invalidate(getAllGroupsNotifierProvider);
                  ref.invalidate(getAllSingleChatsNotifierProvider);
                  // ref.invalidate(getGroupChatsProvider);
                  // ref.invalidate(getSingleChatMessageProvider);
                  ref.invalidate(localStorageServiceProvider);
                  (widget.newGroup ?? false)
                      ? context.navigateAndReplace(BottomBar(initialIndex: 2))
                      : context.pop();
                },
                child: Image.asset('assets/images/ic_back_arrow.png'),
              ),
            ),
            title: Row(
              children: [
                Container(
                  height: 48.h,
                  width: 48.w,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(18),
                  ),
                  child:
                      profilePicture.isNotEmpty
                          ? NetworkImageWidget(
                            imageUrl:
                                "${AppUrls.imageBaseUrl}${profilePicture}",
                            fit: BoxFit.cover,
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
                8.horizontalSpace,
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      groupDetail.when(
                        data:
                            (data) => Text(
                              groupName,
                              maxLines: 2,
                              style: TextStyle(
                                fontSize: 16.sp,
                                fontWeight: FontWeight.w700,
                                color: MalakColors.primary,
                              ),
                            ),
                        loading:
                            () => ShimmerWidget.rectangular(
                              width: 111.w,
                              height: 16.h,
                            ),
                        error:
                            (error, stackTrace) => Text(
                              'Error',
                              style: TextStyle(
                                fontSize: 16.sp,
                                fontWeight: FontWeight.w700,
                                color: MalakColors.primary,
                              ),
                            ),
                      ),
                      groupDetail.when(
                        data:
                            (data) => InkWell(
                              onTap: () {
                                context.navigateTo(
                                  GroupDetailPage(groupDetail: groupDetail),
                                );
                              },
                              child: Text(
                                "${memberCount} members",
                                style: TextStyle(
                                  fontSize: 12.sp,
                                  fontWeight: FontWeight.w500,
                                  color: MalakColors.chatContainer,
                                ),
                              ),
                            ),
                        loading:
                            () => ShimmerWidget.rectangular(
                              width: 40.w,
                              height: 12.h,
                            ),
                        error:
                            (error, stackTrace) => Text(
                              '',
                              style: TextStyle(
                                fontSize: 12.sp,
                                fontWeight: FontWeight.w500,
                                color: MalakColors.chatContainer,
                              ),
                            ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            actions: [
              Padding(
                padding: const EdgeInsets.only(right: 4),
                // child:
                // GestureDetector(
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
                //         overlaySize.height - position.dy - buttonSize.height,
                //       ),
                //       color: Colors.white,
                //       shape: RoundedRectangleBorder(
                //         borderRadius: BorderRadius.circular(12.r),
                //       ),
                //       items: [
                //         PopupMenuItem(
                //           value: 'block',
                //           child: Text(
                //             'Block',
                //             style: TextStyle(
                //               color: Colors.black,
                //               fontSize: 16.sp,
                //             ),
                //           ),
                //         ),
                //         PopupMenuItem(
                //           value: 'report',
                //           child: Text(
                //             'Report',
                //             style: TextStyle(
                //               color: Colors.black,
                //               fontSize: 16.sp,
                //             ),
                //           ),
                //         ),
                //       ],
                //     );
                //     if (selected == 'block') {
                //     } else if (selected == 'report') {}
                //   },
                child: Image.asset(
                  'assets/images/ic_more.png',
                  height: 24.h,
                  width: 24.w,
                  color: MalakColors.primary,
                ),
              ),
              // ),
            ],
          ),
          body: RefreshIndicator(
            color: MalakColors.primary,
            onRefresh: () async {
              ref.invalidate(
                getMessagesProvider(widget.groupId!, isGroupMessage),
              );
              ref.invalidate(groupDetailsProvider(widget.groupId.toString()));
            },
            child: SingleChildScrollView(
              reverse: true,
              controller: scrollController,
              padding: EdgeInsets.symmetric(horizontal: 24),
              child: Column(
                children: [
                  PaginationWidgets<Messages, PaginationResponse<Messages>>(
                    reverse: true,
                    value: ref.watch(
                      GroupChatNotifierProvider(int.parse(widget.groupId!)),
                    ),
                    onLoadMore:
                        () =>
                            ref
                                .read(
                                  GroupChatNotifierProvider(
                                    int.parse(widget.groupId!),
                                  ).notifier,
                                )
                                .loadMore(),
                    canLoadMore:
                        () =>
                            ref
                                .read(
                                  GroupChatNotifierProvider(
                                    int.parse(widget.groupId!),
                                  ).notifier,
                                )
                                .canLoadMore(),
                    separator: 0.verticalSpace,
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

                    itemBuilder: (int index, Messages data, fullList) {
                      final chatMessage = data;
                      final isMe = chatMessage.fromUserId == userDetail?.id;
                      final profilePic = chatMessage.sender?.profilePicture;
                      final GlobalKey messagesKey = GlobalKey();
                      final currentDate = DateTime(
                        (chatMessage.createdAt ?? DateTime.now()).year,
                        (chatMessage.createdAt ?? DateTime.now()).month,
                        (chatMessage.createdAt ?? DateTime.now()).day,
                      );
                      DateTime? nextDate;
                      if (index < fullList.length - 1) {
                        final next = fullList[index + 1];
                        nextDate = DateTime(
                          (next.createdAt ?? DateTime.now()).year,
                          (next.createdAt ?? DateTime.now()).month,
                          (next.createdAt ?? DateTime.now()).day,
                        );
                      }
                      final shouldShowDateHeader =
                          nextDate == null || !isSameDay(currentDate, nextDate);
                      //                   DateTime? nextDate;
                      //                  if (index < fullList.length - 1) {
                      //   final next = fullList[index + 1];
                      //   nextDate = DateTime(
                      //     (next.createdAt ?? DateTime.now()).year,
                      //     (next.createdAt ?? DateTime.now()).month,
                      //     (next.createdAt ?? DateTime.now()).day,
                      //   );
                      // }

                      // // Show date header when:
                      // // 1. It's the first item visually (last in array) - newest message
                      // // 2. Current date is different from the next date (previous chronologically)
                      // final shouldShowDateHeader = nextDate == null || !isSameDay(currentDate, nextDate);
                      return Column(
                        children: [
                          //  12.verticalSpace,
                          if (shouldShowDateHeader)
                            Padding(
                              padding: const EdgeInsets.symmetric(vertical: 0),
                              child: Row(
                                children: [
                                  const Expanded(
                                    child: Divider(
                                      color: Color(0xFFE8E6EA),
                                      thickness: 1,
                                    ),
                                  ),
                                  15.horizontalSpace,
                                  Text(
                                    getFormattedDateSeparator(currentDate),
                                    style: TextStyle(
                                      color: MalakColors.chatContainer,
                                      fontSize: 12.sp,
                                      fontWeight: FontWeight.w400,
                                    ),
                                  ),
                                  15.horizontalSpace,
                                  const Expanded(
                                    child: Divider(
                                      color: Color(0xFFE8E6EA),
                                      thickness: 1,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          Align(
                            alignment:
                                isMe
                                    ? Alignment.centerRight
                                    : Alignment.centerLeft,
                            child: Padding(
                              padding: const EdgeInsets.symmetric(vertical: 4),
                              child: Column(
                                crossAxisAlignment:
                                    isMe
                                        ? CrossAxisAlignment.end
                                        : CrossAxisAlignment.start,
                                children: [
                                  Stack(
                                    clipBehavior: Clip.none,
                                    children: [
                                      Padding(
                                        padding: EdgeInsets.only(
                                          top: 10,
                                          right: isMe ? 20 : 0,
                                          left: isMe ? 0 : 20,
                                        ),
                                        child: Container(
                                          key: messagesKey,
                                          child: GestureDetector(
                                            onLongPress: () {
                                              showDialog(
                                                context: context,
                                                barrierDismissible: true,
                                                builder: (context) {
                                                  return ReactionsDialogWidget(
                                                    id: messagesKey.toString(),
                                                    messageWidget:
                                                        _buildMessageBubble(
                                                          chatMessage,
                                                          isMe,
                                                          profilePic,
                                                        ),
                                                    onReactionTap: (reaction) {
                                                      MessageReaction?
                                                      userReaction;

                                                      for (final r
                                                          in chatMessage
                                                              .messageReactions!) {
                                                        if (r.reaction ==
                                                                reaction &&
                                                            r.userId ==
                                                                userDetail!
                                                                    .id) {
                                                          userReaction = r;
                                                          break;
                                                        }
                                                      }

                                                      if (userReaction !=
                                                          null) {
                                                        ref
                                                            .read(
                                                              chatNotifierProvider
                                                                  .notifier,
                                                            )
                                                            .removeMessageReaction(
                                                              chatMessage.id ??
                                                                  0,
                                                            );
                                                      } else if (reaction ==
                                                          '➕') {
                                                        _showEmojiPickers(
                                                          chatMessage,
                                                          index,
                                                        );
                                                      } else if (reaction
                                                          .isNotEmpty) {
                                                        ref
                                                            .read(
                                                              chatNotifierProvider
                                                                  .notifier,
                                                            )
                                                            .messageReaction(
                                                              chatMessage.id ??
                                                                  0,
                                                              reaction,
                                                            );
                                                      }
                                                    },
                                                    widgetAlignment:
                                                        isMe
                                                            ? Alignment
                                                                .centerRight
                                                            : Alignment
                                                                .centerLeft,
                                                    menuItems: [],
                                                    onContextMenuTap:
                                                        (menuItem) {},
                                                  );
                                                },
                                              );
                                            },
                                            child: _buildMessageBubble(
                                              chatMessage,
                                              isMe,
                                              profilePic,
                                            ),
                                          ),
                                        ),
                                      ),
                                      // if (_localReactions[index] != null)
                                      Positioned(
                                        bottom: isMe ? -12 : -8,
                                        right: isMe ? 18 : 2,
                                        child:
                                            chatMessage
                                                    .messageReactions!
                                                    .isNotEmpty
                                                ? Container(
                                                  padding:
                                                      const EdgeInsets.symmetric(
                                                        horizontal: 3,
                                                        vertical: 0,
                                                      ),
                                                  decoration: BoxDecoration(
                                                    color: Colors.white,
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                          20,
                                                        ),
                                                    boxShadow: [
                                                      BoxShadow(
                                                        color: Colors.black12,
                                                        blurRadius: 4,
                                                      ),
                                                    ],
                                                  ),
                                                  child: Builder(
                                                    builder: (context) {
                                                      final reactionMap = chatMessage
                                                          .messageReactions!
                                                          .fold<
                                                            Map<String, int>
                                                          >({}, (
                                                            map,
                                                            reaction,
                                                          ) {
                                                            map[reaction
                                                                    .reaction] =
                                                                (map[reaction
                                                                        .reaction] ??
                                                                    0) +
                                                                1;
                                                            return map;
                                                          });
                                                      final entries =
                                                          reactionMap.entries
                                                              .toList();

                                                      final displayReactions =
                                                          entries.take(2).map((
                                                            entry,
                                                          ) {
                                                            return entry.value >
                                                                    1
                                                                ? '${entry.key} x${entry.value}'
                                                                : entry.key;
                                                          }).toList();

                                                      final remainingCount =
                                                          entries.length - 2;

                                                      if (remainingCount > 0) {
                                                        displayReactions.add(
                                                          '+$remainingCount',
                                                        );
                                                      }

                                                      return Text(
                                                        displayReactions.join(
                                                          ', ',
                                                        ),
                                                        style: const TextStyle(
                                                          fontSize: 13,
                                                        ),
                                                      );
                                                    },
                                                  ),
                                                )
                                                : const SizedBox.shrink(),
                                      ),
                                      Positioned(
                                        top: 8,
                                        right: isMe ? -3 : null,
                                        left: isMe ? null : -3,
                                        child: _buildProfileImage(
                                          profilePic,
                                          size: 20,
                                        ),
                                      ),
                                    ],
                                  ),
                                  chatMessage.messageReactions!.isNotEmpty
                                      ? 8.verticalSpace
                                      : 4.verticalSpace,

                                  Padding(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 20,
                                    ),
                                    child: Row(
                                      mainAxisSize: MainAxisSize.min,
                                      mainAxisAlignment:
                                          isMe
                                              ? MainAxisAlignment.end
                                              : MainAxisAlignment.start,
                                      children: [
                                        Text(
                                          timeago.format(
                                            chatMessage.scheduledAt != null
                                                ? DateTime.parse(
                                                  chatMessage.scheduledAt!,
                                                )
                                                : chatMessage.createdAt ??
                                                    DateTime.now(),
                                          ),

                                          style: TextStyle(
                                            color: Colors.grey,
                                            fontSize: 12,
                                          ),
                                        ),
                                        if (isMe) ...[
                                          4.horizontalSpace,
                                          (() {
                                            try {
                                              final decoded =
                                                  jsonDecode(
                                                        chatMessage.readBy ??
                                                            '[]',
                                                      )
                                                      as List<dynamic>;
                                              final senderId =
                                                  chatMessage.fromUserId;
                                              final userId = userDetail!.id;
                                              final othersWhoRead =
                                                  decoded
                                                      .where(
                                                        (id) => id != userId,
                                                      )
                                                      .toList();
                                              final memberCountInt =
                                                  int.tryParse(
                                                    memberCount.toString(),
                                                  ) ??
                                                  1;
                                              print('ReadBy (raw): $decoded');
                                              print(
                                                'Others who read: $othersWhoRead',
                                              );
                                              print(
                                                'Expected others: ${memberCountInt - 1}',
                                              );
                                              print(
                                                'IsMe: ${userId == senderId}',
                                              );
                                              final isReadByAllOthers =
                                                  othersWhoRead.length ==
                                                  (memberCountInt - 1);
                                              final isSentByMe =
                                                  userId == senderId;
                                              return Icon(
                                                (isSentByMe &&
                                                        isReadByAllOthers)
                                                    ? Icons.done_all
                                                    : Icons.check,
                                                size: 14,
                                                color:
                                                    (isSentByMe &&
                                                            isReadByAllOthers)
                                                        ? Colors.blue
                                                        : Colors.grey,
                                              );
                                            } catch (e) {
                                              print('Error reading readBy: $e');
                                              return const Icon(
                                                Icons.check,
                                                size: 14,
                                                color: Colors.grey,
                                              );
                                            }
                                          })(),
                                        ],
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      );

                      //  AsyncWidget(
                      //   onRetry: () {
                      //     ref.invalidate(
                      //       getMessagesProvider(widget.groupId!, isGroupMessage),
                      //     );
                      //     ref.invalidate(
                      //       groupDetailsProvider(widget.groupId.toString()),
                      //     );
                      //   },
                      //   value: message,
                      //   data: (value) {
                      //     final messageList = value.data?.data;
                      //     return Column(
                      //       children: [
                      //         27.verticalSpace,

                      //         // if (messageList == null || messageList.isEmpty)
                      //         //   Padding(
                      //         //     padding: EdgeInsets.only(
                      //         //       top: 33,
                      //         //       left: MediaQuery.sizeOf(context).width / 3,
                      //         //     ),
                      //         //     child: Text("No message yet"),
                      //         //   )
                      //         // else
                      //         //   ListView.builder(
                      //         //     shrinkWrap: true,
                      //         //     physics: NeverScrollableScrollPhysics(),
                      //         //     reverse: true,
                      //         //     padding: const EdgeInsets.symmetric(vertical: 21),
                      //         //     itemCount: messageList.length,
                      //         //     itemBuilder: (context, index) {
                      //         //       final chatMessage = messageList[index];
                      //         //       final isMe =
                      //         //           chatMessage.fromUserId == userDetail!.id;
                      //         //       final profilePic =
                      //         //           chatMessage.sender?.profilePicture;
                      //         //       final GlobalKey messagesKey = GlobalKey();
                      //         //       final currentDate = DateTime(
                      //         //         (chatMessage.createdAt ?? DateTime.now()).year,
                      //         //         (chatMessage.createdAt ?? DateTime.now()).month,
                      //         //         (chatMessage.createdAt ?? DateTime.now()).day,
                      //         //       );
                      //         //       DateTime? nextDate;
                      //         //       if (index < messageList.length - 1) {
                      //         //         final next = messageList[index + 1];
                      //         //         nextDate = DateTime(
                      //         //           (next.createdAt ?? DateTime.now()).year,
                      //         //           (next.createdAt ?? DateTime.now()).month,
                      //         //           (next.createdAt ?? DateTime.now()).day,
                      //         //         );
                      //         //       }
                      //         //       final shouldShowDateHeader =
                      //         //           nextDate == null ||
                      //         //           !isSameDay(currentDate, nextDate);
                      //         //       return Column(
                      //         //         children: [
                      //         //           if (shouldShowDateHeader)
                      //         //             Padding(
                      //         //               padding: const EdgeInsets.symmetric(
                      //         //                 vertical: 0,
                      //         //               ),
                      //         //               child: Row(
                      //         //                 children: [
                      //         //                   const Expanded(
                      //         //                     child: Divider(
                      //         //                       color: Color(0xFFE8E6EA),
                      //         //                       thickness: 1,
                      //         //                     ),
                      //         //                   ),
                      //         //                   15.horizontalSpace,
                      //         //                   Text(
                      //         //                     getFormattedDateSeparator(
                      //         //                       currentDate,
                      //         //                     ),
                      //         //                     style: TextStyle(
                      //         //                       color: MalakColors.chatContainer,
                      //         //                       fontSize: 12.sp,
                      //         //                       fontWeight: FontWeight.w400,
                      //         //                     ),
                      //         //                   ),
                      //         //                   15.horizontalSpace,
                      //         //                   const Expanded(
                      //         //                     child: Divider(
                      //         //                       color: Color(0xFFE8E6EA),
                      //         //                       thickness: 1,
                      //         //                     ),
                      //         //                   ),
                      //         //                 ],
                      //         //               ),
                      //         //             ),
                      //         //           Align(
                      //         //             alignment:
                      //         //                 isMe
                      //         //                     ? Alignment.centerRight
                      //         //                     : Alignment.centerLeft,
                      //         //             child: Padding(
                      //         //               padding: const EdgeInsets.symmetric(
                      //         //                 vertical: 4,
                      //         //               ),
                      //         //               child: Column(
                      //         //                 crossAxisAlignment:
                      //         //                     isMe
                      //         //                         ? CrossAxisAlignment.end
                      //         //                         : CrossAxisAlignment.start,
                      //         //                 children: [
                      //         //                   Stack(
                      //         //                     clipBehavior: Clip.none,
                      //         //                     children: [
                      //         //                       Padding(
                      //         //                         padding: EdgeInsets.only(
                      //         //                           top: 10,
                      //         //                           right: isMe ? 20 : 0,
                      //         //                           left: isMe ? 0 : 20,
                      //         //                         ),
                      //         //                         child: Container(
                      //         //                           key: messagesKey,
                      //         //                           child: GestureDetector(
                      //         //                             onLongPress: () {
                      //         //                               showDialog(
                      //         //                                 context: context,
                      //         //                                 barrierDismissible: true,
                      //         //                                 builder: (context) {
                      //         //                                   return ReactionsDialogWidget(
                      //         //                                     id:
                      //         //                                         messagesKey
                      //         //                                             .toString(),
                      //         //                                     messageWidget:
                      //         //                                         _buildMessageBubble(
                      //         //                                           chatMessage,
                      //         //                                           isMe,
                      //         //                                           profilePic,
                      //         //                                         ),
                      //         //                                     onReactionTap: (
                      //         //                                       reaction,
                      //         //                                     ) {
                      //         //                                       MessageReaction?
                      //         //                                       userReaction;

                      //         //                                       for (final r
                      //         //                                           in chatMessage
                      //         //                                               .messageReactions!) {
                      //         //                                         if (r.reaction ==
                      //         //                                                 reaction &&
                      //         //                                             r.userId ==
                      //         //                                                 userDetail
                      //         //                                                     .id) {
                      //         //                                           userReaction =
                      //         //                                               r;
                      //         //                                           break;
                      //         //                                         }
                      //         //                                       }

                      //         //                                       if (userReaction !=
                      //         //                                           null) {
                      //         //                                         ref
                      //         //                                             .read(
                      //         //                                               chatNotifierProvider
                      //         //                                                   .notifier,
                      //         //                                             )
                      //         //                                             .removeMessageReaction(
                      //         //                                               chatMessage
                      //         //                                                       .id ??
                      //         //                                                   0,
                      //         //                                             );
                      //         //                                       } else if (reaction ==
                      //         //                                           '➕') {
                      //         //                                         _showEmojiPickers(
                      //         //                                           chatMessage,
                      //         //                                           index,
                      //         //                                         );
                      //         //                                       } else if (reaction
                      //         //                                           .isNotEmpty) {
                      //         //                                         ref
                      //         //                                             .read(
                      //         //                                               chatNotifierProvider
                      //         //                                                   .notifier,
                      //         //                                             )
                      //         //                                             .messageReaction(
                      //         //                                               chatMessage
                      //         //                                                       .id ??
                      //         //                                                   0,
                      //         //                                               reaction,
                      //         //                                             );
                      //         //                                       }
                      //         //                                     },
                      //         //                                     widgetAlignment:
                      //         //                                         isMe
                      //         //                                             ? Alignment
                      //         //                                                 .centerRight
                      //         //                                             : Alignment
                      //         //                                                 .centerLeft,
                      //         //                                       menuItems: [],
                      //         //                                     onContextMenuTap:
                      //         //                                         (menuItem) {},
                      //         //                                   );
                      //         //                                 },
                      //         //                               );
                      //         //                             },
                      //         //                             child: _buildMessageBubble(
                      //         //                               chatMessage,
                      //         //                               isMe,
                      //         //                               profilePic,
                      //         //                             ),
                      //         //                           ),
                      //         //                         ),
                      //         //                       ),
                      //         //                       // if (_localReactions[index] != null)
                      //         //                       Positioned(
                      //         //                         bottom: isMe ? -12 : -8,
                      //         //                         right: isMe ? 18 : 2,
                      //         //                         child:
                      //         //                             chatMessage
                      //         //                                     .messageReactions!
                      //         //                                     .isNotEmpty
                      //         //                                 ? Container(
                      //         //                                   padding:
                      //         //                                       const EdgeInsets.symmetric(
                      //         //                                         horizontal: 3,
                      //         //                                         vertical: 0,
                      //         //                                       ),
                      //         //                                   decoration: BoxDecoration(
                      //         //                                     color: Colors.white,
                      //         //                                     borderRadius:
                      //         //                                         BorderRadius.circular(
                      //         //                                           20,
                      //         //                                         ),
                      //         //                                     boxShadow: [
                      //         //                                       BoxShadow(
                      //         //                                         color:
                      //         //                                             Colors
                      //         //                                                 .black12,
                      //         //                                         blurRadius: 4,
                      //         //                                       ),
                      //         //                                     ],
                      //         //                                   ),
                      //         //                                   child: Builder(
                      //         //                                     builder: (context) {
                      //         //                                       final reactionMap = chatMessage
                      //         //                                           .messageReactions!
                      //         //                                           .fold<
                      //         //                                             Map<
                      //         //                                               String,
                      //         //                                               int
                      //         //                                             >
                      //         //                                           >({}, (
                      //         //                                             map,
                      //         //                                             reaction,
                      //         //                                           ) {
                      //         //                                             map[reaction
                      //         //                                                     .reaction] =
                      //         //                                                 (map[reaction
                      //         //                                                         .reaction] ??
                      //         //                                                     0) +
                      //         //                                                 1;
                      //         //                                             return map;
                      //         //                                           });
                      //         //                                       final entries =
                      //         //                                           reactionMap
                      //         //                                               .entries
                      //         //                                               .toList();

                      //         //                                       final displayReactions =
                      //         //                                           entries.take(2).map((
                      //         //                                             entry,
                      //         //                                           ) {
                      //         //                                             return entry.value >
                      //         //                                                     1
                      //         //                                                 ? '${entry.key} x${entry.value}'
                      //         //                                                 : entry
                      //         //                                                     .key;
                      //         //                                           }).toList();

                      //         //                                       final remainingCount =
                      //         //                                           entries.length -
                      //         //                                           2;

                      //         //                                       if (remainingCount >
                      //         //                                           0) {
                      //         //                                         displayReactions.add(
                      //         //                                           '+$remainingCount',
                      //         //                                         );
                      //         //                                       }

                      //         //                                       return Text(
                      //         //                                         displayReactions
                      //         //                                             .join(', '),
                      //         //                                         style:
                      //         //                                             const TextStyle(
                      //         //                                               fontSize:
                      //         //                                                   13,
                      //         //                                             ),
                      //         //                                       );
                      //         //                                     },
                      //         //                                   ),
                      //         //                                 )
                      //         //                                 : const SizedBox.shrink(),
                      //         //                       ),
                      //         //                       Positioned(
                      //         //                         top: 8,
                      //         //                         right: isMe ? -3 : null,
                      //         //                         left: isMe ? null : -3,
                      //         //                         child: _buildProfileImage(
                      //         //                           profilePic,
                      //         //                           size: 20,
                      //         //                         ),
                      //         //                       ),
                      //         //                     ],
                      //         //                   ),
                      //         //                   chatMessage.messageReactions!.isNotEmpty
                      //         //                       ? 8.verticalSpace
                      //         //                       : 4.verticalSpace,

                      //         //                   Padding(
                      //         //                     padding: const EdgeInsets.symmetric(
                      //         //                       horizontal: 20,
                      //         //                     ),
                      //         //                     child: Row(
                      //         //                       mainAxisSize: MainAxisSize.min,
                      //         //                       mainAxisAlignment:
                      //         //                           isMe
                      //         //                               ? MainAxisAlignment.end
                      //         //                               : MainAxisAlignment.start,
                      //         //                       children: [
                      //         //                         Text(
                      //         //                           timeago.format(
                      //         //                             chatMessage.scheduledAt !=
                      //         //                                     null
                      //         //                                 ? DateTime.parse(
                      //         //                                   chatMessage
                      //         //                                       .scheduledAt!,
                      //         //                                 )
                      //         //                                 : chatMessage.createdAt ??
                      //         //                                     DateTime.now(),
                      //         //                           ),

                      //         //                           style: TextStyle(
                      //         //                             color: Colors.grey,
                      //         //                             fontSize: 12,
                      //         //                           ),
                      //         //                         ),
                      //         //                         if (isMe) ...[
                      //         //                           4.horizontalSpace,
                      //         //                           (() {
                      //         //                             try {
                      //         //                               final decoded =
                      //         //                                   jsonDecode(
                      //         //                                         chatMessage
                      //         //                                                 .readBy ??
                      //         //                                             '[]',
                      //         //                                       )
                      //         //                                       as List<dynamic>;
                      //         //                               final senderId =
                      //         //                                   chatMessage.fromUserId;
                      //         //                               final userId =
                      //         //                                   userDetail.id;
                      //         //                               final othersWhoRead =
                      //         //                                   decoded
                      //         //                                       .where(
                      //         //                                         (id) =>
                      //         //                                             id != userId,
                      //         //                                       )
                      //         //                                       .toList();
                      //         //                               final memberCountInt =
                      //         //                                   int.tryParse(
                      //         //                                     memberCount
                      //         //                                         .toString(),
                      //         //                                   ) ??
                      //         //                                   1;
                      //         //                               print(
                      //         //                                 'ReadBy (raw): $decoded',
                      //         //                               );
                      //         //                               print(
                      //         //                                 'Others who read: $othersWhoRead',
                      //         //                               );
                      //         //                               print(
                      //         //                                 'Expected others: ${memberCountInt - 1}',
                      //         //                               );
                      //         //                               print(
                      //         //                                 'IsMe: ${userId == senderId}',
                      //         //                               );
                      //         //                               final isReadByAllOthers =
                      //         //                                   othersWhoRead.length ==
                      //         //                                   (memberCountInt - 1);
                      //         //                               final isSentByMe =
                      //         //                                   userId == senderId;
                      //         //                               return Icon(
                      //         //                                 (isSentByMe &&
                      //         //                                         isReadByAllOthers)
                      //         //                                     ? Icons.done_all
                      //         //                                     : Icons.check,
                      //         //                                 size: 14,
                      //         //                                 color:
                      //         //                                     (isSentByMe &&
                      //         //                                             isReadByAllOthers)
                      //         //                                         ? Colors.blue
                      //         //                                         : Colors.grey,
                      //         //                               );
                      //         //                             } catch (e) {
                      //         //                               print(
                      //         //                                 'Error reading readBy: $e',
                      //         //                               );
                      //         //                               return const Icon(
                      //         //                                 Icons.check,
                      //         //                                 size: 14,
                      //         //                                 color: Colors.grey,
                      //         //                               );
                      //         //                             }
                      //         //                           })(),
                      //         //                         ],
                      //         //                       ],
                      //         //                     ),
                      //         //                   ),
                      //         //                 ],
                      //         //               ),
                      //         //             ),
                      //         //           ),
                      //         //         ],
                      //         //       );
                      //         //     },
                      //         //   ),
                      //         150.verticalSpace,
                      //       ],
                      //     );
                      //   },
                      // ),
                    },
                  ),
                  144.verticalSpace,
                ],
              ),
            ),
          ),
          bottomSheet: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                padding: EdgeInsets.only(top: 16, bottom: 16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  boxShadow: [
                    BoxShadow(
                      color: MalakColors.primary.withValues(alpha: 0.1),
                      offset: const Offset(0, -4),
                      blurRadius: 8,
                      spreadRadius: 1,
                    ),
                  ],
                ),
                child: BottomAppBar(
                  child: TextFormField(
                    textInputAction: TextInputAction.done,
                    controller: _controller,
                    focusNode: _focusNode,
                    onTapOutside: (event) {
                      _focusNode.unfocus();
                      FocusScope.of(context).unfocus();
                    },
                    style: TextStyle(
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w600,
                      color: MalakColors.primary,
                    ),
                    maxLines: 1,
                    cursorColor: MalakColors.primary,
                    decoration: InputDecoration(
                      prefixIcon: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          IconButton(
                            icon: Icon(
                              _showEmojiPicker
                                  ? Icons.keyboard
                                  : Icons.emoji_emotions_outlined,
                              color: MalakColors.chatContainer,
                            ),
                            onPressed: () {
                              setState(() {
                                _showEmojiPicker = !_showEmojiPicker;
                              });

                              if (_showEmojiPicker) {
                                FocusScope.of(context).unfocus();
                              } else {
                                _focusNode.requestFocus();
                              }
                            },
                          ),
                        ],
                      ),
                      fillColor: MalakColors.filledColor,
                      filled: true,
                      hintText: 'Type your message...',
                      hintStyle: TextStyle(
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w600,
                        color: const Color(0xFFAAC4CC),
                      ),
                      border: InputBorder.none,
                      suffixIcon: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          8.horizontalSpace,
                          GestureDetector(
                            onTap: () {
                              showDialog(
                                context: context,
                                barrierDismissible: true,
                                builder: (context) {
                                  return Dialog(
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(16),
                                    ),
                                    insetPadding: const EdgeInsets.symmetric(
                                      horizontal: 20,
                                      vertical: 24,
                                    ),
                                    child: RecordingPopupContent(
                                      groupId: widget.groupId,
                                    ),
                                  );
                                },
                              );
                            },
                            child: Image.asset(
                              'assets/images/ic_microphone.png',
                              height: 20,
                              width: 20,
                            ),
                          ),
                          8.horizontalSpace,
                          Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 4.0,
                            ),
                            child: GestureDetector(
                              onTap: () {
                                if (_controller.text.isNotEmpty) {
                                  final text = _controller.text.trim();
                                  notifier.updateMessage(text);
                                }
                                notifier.updateGroupId(
                                  widget.groupId.toString(),
                                );
                                notifier.updateIsGroupMessage(1);
                                ref
                                    .read(feedNotifierProvider.notifier)
                                    .share(isChatOrGroup: true);
                                _controller.clear();
                                _showEmojiPicker = false;
                                FocusScope.of(context).unfocus();
                              },
                              child: Image.asset(
                                'assets/images/ic_send.png',
                                height: 48.h,
                                width: 48.w,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),

              if (_showEmojiPicker)
                SizedBox(
                  height: 250,
                  child: EmojiPicker(
                    textEditingController: _controller,
                    config: Config(
                      height: 256,
                      checkPlatformCompatibility: true,
                      emojiViewConfig: EmojiViewConfig(
                        emojiSizeMax: 28,
                        verticalSpacing: 0,
                        horizontalSpacing: 0,
                        gridPadding: EdgeInsets.zero,
                        recentsLimit: 28,
                        replaceEmojiOnLimitExceed: false,
                        noRecents: const Text(
                          'No Recents',
                          style: TextStyle(fontSize: 20, color: Colors.black26),
                          textAlign: TextAlign.center,
                        ),
                        loadingIndicator: LoadingWidget(),
                        buttonMode: ButtonMode.MATERIAL,
                      ),
                      skinToneConfig: const SkinToneConfig(),
                      categoryViewConfig: const CategoryViewConfig(),
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildMessageBubble(chatMessage, bool isMe, String? profilePic) {
    return Container(
      padding: const EdgeInsets.only(left: 14, right: 14, top: 11, bottom: 9),
      constraints: BoxConstraints(
        maxWidth: MediaQuery.of(context).size.width * 0.7,
      ),
      decoration: BoxDecoration(
        gradient: isMe ? null : MalakColors.primaryGradient,
        color: isMe ? MalakColors.primary : null,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(16),
          topRight: Radius.circular(16),
          bottomLeft: Radius.circular(isMe ? 16 : 0),
          bottomRight: Radius.circular(isMe ? 0 : 16),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (!isMe &&
              chatMessage.sender?.name != null &&
              chatMessage.sender!.name!.isNotEmpty)
            Text(
              chatMessage.sender!.name!,
              style: TextStyle(
                fontSize: 13.sp,
                fontWeight: FontWeight.w700,
                color: MalakColors.textSecondary,
              ),
            ),
          if (chatMessage.mediaUrl != null && chatMessage.mediaUrl!.isNotEmpty)
            AudioPlayerBubble(audioUrl: chatMessage.mediaUrl!),
          if (chatMessage.mediaUrl != null && chatMessage.mediaUrl!.isNotEmpty)
            8.verticalSpace,
          if (chatMessage.message != null &&
              chatMessage.message!.isNotEmpty) ...[
            Text(
              chatMessage.message ?? '',
              style: TextStyle(
                color: isMe ? Colors.white : Colors.black87,
                fontSize: 16.sp,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildProfileImage(String? profilePic, {double size = 24}) {
    return Container(
      height: size,
      width: size,
      decoration: BoxDecoration(borderRadius: BorderRadius.circular(18)),
      child:
          profilePic != null && profilePic.isNotEmpty
              ? NetworkImageWidget(
                imageUrl: "${AppUrls.imageBaseUrl}${profilePic}",
                fit: BoxFit.cover,
              )
              : Container(
                height: 48.h,
                width: 48.w,
                decoration: BoxDecoration(
                  color: Colors.black,
                  shape: BoxShape.circle,
                ),
                child: Padding(
                  padding: const EdgeInsets.all(3.0),
                  child: SvgPicture.asset(
                    "assets/images/dummy_user.svg",
                    height: 24.h,
                    width: 24.w,
                  ),
                ),
              ),
    );
  }
}
