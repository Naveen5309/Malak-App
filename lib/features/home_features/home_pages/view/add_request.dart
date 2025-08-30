import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:flutter_datetime_picker_plus/flutter_datetime_picker_plus.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:malak/core/utils/appbutton.dart';
import 'package:malak/core/utils/colors.dart';
import 'package:malak/core/utils/navigation.dart';
import 'package:malak/features/home_features/contacts/notifier/provider/sharing_provider.dart';
import 'package:malak/features/home_features/home_pages/notifier/Provider/daily_affiremations.dart';
import 'package:malak/features/home_features/home_pages/notifier/Provider/get_feed.dart';
import 'package:malak/features/home_features/home_pages/notifier/Provider/recoording_provider.dart';
import 'package:malak/features/home_features/home_pages/notifier/feed_notifier.dart';
import 'package:malak/features/home_features/home_pages/state/feed_state.dart';
import 'package:malak/features/home_features/home_pages/view/bottombar.dart';
import 'package:malak/features/home_features/messages/view/chat_detail_page.dart';
import 'package:malak/features/home_features/messages/view/single_chat_page.dart';

class AddRequest extends ConsumerStatefulWidget {
  final String? groupId;
  final int? userId;
  final bool isFromNewChat;
  final bool isFromGroupChat;
  final bool isFromContactPage;
  AddRequest({
    super.key,
    this.groupId,
    this.userId,
    this.isFromNewChat = false,
    this.isFromGroupChat = false,
    this.isFromContactPage = false,
  });

  @override
  ConsumerState<AddRequest> createState() => _AddRequestState();
}

class _AddRequestState extends ConsumerState<AddRequest> {
  TextEditingController textController = TextEditingController();
  final FocusNode _textFocusNode = FocusNode();

  DateTime? selectedDateTime;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final notifier = ref.read(shareFormProvider.notifier);
      if (widget.groupId != null) {
        notifier.updateGroupId(widget.groupId!);
        notifier.updateIsGroupMessage(widget.groupId != null ? 1 : 0);
      }
      if (widget.userId != null) {
        notifier.updateUserId(widget.userId!);
      }
      ref.listenManual(feedNotifierProvider, (previous, next) {
        if (!mounted) return;
        switch (next) {
          case AsyncData<FeedState?> data when data.value != null:
            final feedData = data.value;
            if (feedData?.feedState == FeedStateEvent.sendMessage) {
              final message = feedData?.response ?? 'send message';
              if (widget.groupId != null) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(message),
                    backgroundColor: Colors.green,
                    duration: Duration(seconds: 1),
                  ),
                );
                // context.navigateAndReplace(ChatDetailPage(newGroup: true, groupId: widget.groupId));
                context.navigateAndRemoveUntil(
                  ChatDetailPage(newGroup: true, groupId: widget.groupId),
                );
                ref.read(recordingProviderProvider.notifier).clearRecording();
              } else {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(message),
                    backgroundColor: Colors.green,
                    duration: Duration(seconds: 1),
                  ),
                );
                context.navigateAndRemoveUntil(
                  SingleChatPage(
                    newChat: true,
                    userId: widget.userId!,
                    fromAddRequest: true,
                  ),
                );
                // context.navigateAndReplace(SingleChatPage(newChat: true, userId: widget.userId!));
                ref.read(recordingProviderProvider.notifier).clearRecording();
              }
              notifier.resetForm();
              break;
            }
            if (feedData?.feedState == FeedStateEvent.feedShare) {
              final message = feedData?.response ?? 'Feed share successfully';
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(message),
                  backgroundColor: Colors.green,
                  duration: Duration(seconds: 1),
                ),
              );
              ref.invalidate(homeFeedNotifierProvider);
              ref.invalidate(getrDailyAffermationsProvider);
              // ref.invalidate(getFeedAndAffirmationProvider);
              // ref.invalidate(getFeedProvider);
              ref.read(selectedIndexProvider.notifier).state = 0;
              context.pop();
              break;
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

  Future<String?> _showSendChoiceDialog(BuildContext context) {
    return showDialog<String>(
      context: context,
      builder:
          (context) => AlertDialog(
            title: Text(
              "Send Request",
              style: TextStyle(color: MalakColors.primary, fontSize: 22),
            ),
            content: Text(
              "Do you want to send it now or schedule it for later?",
              style: TextStyle(color: MalakColors.chatContainer),
            ),
            actions: [
              TextButton(
                style: ButtonStyle(
                  backgroundColor: WidgetStatePropertyAll(MalakColors.primary),
                ),
                onPressed: () => Navigator.pop(context, 'now'),
                child: Text("Send Now"),
              ),
              TextButton(
                style: ButtonStyle(
                  backgroundColor: WidgetStatePropertyAll(MalakColors.primary),
                ),
                onPressed: () => Navigator.pop(context, 'schedule'),
                child: Text("Schedule"),
              ),
            ],
          ),
    );
  }

  @override
  void dispose() {
    _textFocusNode.dispose();
    textController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final notifier = ref.read(shareFormProvider.notifier);
    final recordingState = ref.watch(recordingProviderProvider);
    final recordingNotifier = ref.read(recordingProviderProvider.notifier);
    final audioPath = recordingState.audioPath;
    String _formatDuration(Duration duration) {
      String twoDigits(int n) => n.toString().padLeft(2, '0');
      final minutes = twoDigits(duration.inMinutes.remainder(60));
      final seconds = twoDigits(duration.inSeconds.remainder(60));
      return '$minutes:$seconds';
    }

    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
      },
      child: Scaffold(
        body: SingleChildScrollView(
          child: Column(
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  68.verticalSpace,
                  Stack(
                    children: [
                      Align(
                        alignment: Alignment.topRight,
                        child: Image.asset(
                          'assets/images/ic_wing.png',
                          height: 214.sp,
                        ),
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          InkWell(
                            onTap: () {
                              ref
                                  .read(recordingProviderProvider.notifier)
                                  .clearRecording();
                              context.pop();
                            },
                            child: Padding(
                              padding: const EdgeInsets.only(left: 5),
                              child: Image.asset(
                                'assets/images/ic_back_arrow.png',
                                width: 24.sp,
                                height: 24.sp,
                              ),
                            ),
                          ),
                          60.verticalSpace,
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 20),
                            child: Text(
                              'Add Request',
                              maxLines: 2,
                              style: TextStyle(
                                color: MalakColors.textPrimary,
                                fontSize: 40.sp,
                                fontWeight: FontWeight.w400,
                                height: 1,
                                letterSpacing: -2.40,
                              ),
                            ),
                          ),
                          24.verticalSpace,
                          Padding(
                            // padding: const EdgeInsets.only(right: 24, left: 18),
                            padding: EdgeInsetsGeometry.symmetric(
                              horizontal: 18,
                            ),
                            child: TextField(
                              controller: textController,
                              focusNode: _textFocusNode,
                              maxLines: 6,
                              onChanged: (value) {
                                notifier.updateMessage(value);
                              },
                              cursorColor: MalakColors.primary,
                              style: TextStyle(
                                fontSize: 16.sp,
                                color: MalakColors.primary,
                              ),
                              decoration: InputDecoration(
                                filled: true,
                                fillColor: MalakColors.filledColor,
                                hintText: 'Write something....',
                                hintStyle: TextStyle(
                                  fontSize: 20.sp,
                                  fontWeight: FontWeight.w400,
                                  color: Color(0xFFAAC4CC),
                                ),
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(12),
                                  borderSide: BorderSide.none,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),

                  24.verticalSpace,
                  if (recordingState.audioPath == null) ...[
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 22),
                      child: DottedBorder(
                        color: MalakColors.primary,
                        strokeWidth: 4,
                        dashPattern: [7, 7],
                        borderType: BorderType.RRect,
                        radius: Radius.circular(16),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 22,
                            vertical: 18,
                          ),
                          child: Column(
                            children: [
                              Container(
                                padding: const EdgeInsets.all(20),
                                decoration: BoxDecoration(
                                  color:
                                      recordingState.isRecording
                                          ? Colors.red.shade50
                                          : Colors.grey.shade50,
                                  borderRadius: BorderRadius.circular(12),
                                  border: Border.all(
                                    color:
                                        recordingState.isRecording
                                            ? Colors.red.shade200
                                            : Colors.grey.shade200,
                                  ),
                                ),
                                child: Column(
                                  children: [
                                    Icon(
                                      recordingState.isRecording
                                          ? Icons.mic
                                          : Icons.mic_none,
                                      size: 48,
                                      color:
                                          recordingState.isRecording
                                              ? Colors.red
                                              : Colors.grey,
                                    ),
                                    const SizedBox(height: 8),
                                    Text(
                                      recordingState.isRecording
                                          ? 'Recording...'
                                          : 'Ready to Record',
                                      style: TextStyle(
                                        fontSize: 18,
                                        fontWeight: FontWeight.bold,
                                        color:
                                            recordingState.isRecording
                                                ? Colors.red
                                                : Colors.grey.shade600,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(height: 18),
                              SizedBox(
                                width: MediaQuery.sizeOf(context).width * 0.75,
                                child: ElevatedButton(
                                  onPressed: () {
                                    recordingNotifier.toggleRecording();
                                  },
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor:
                                        recordingState.isRecording
                                            ? Colors.red
                                            : Colors.blue,
                                    foregroundColor: Colors.white,
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 32,
                                      vertical: 16,
                                    ),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(30),
                                    ),
                                  ),
                                  child: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Icon(
                                        recordingState.isRecording
                                            ? Icons.stop
                                            : Icons.fiber_manual_record,
                                      ),
                                      const SizedBox(width: 8),
                                      Text(
                                        recordingState.isRecording
                                            ? 'Stop Recording'
                                            : 'Start Recording',
                                        style: const TextStyle(fontSize: 16),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                  if (recordingState.audioPath != null) ...[
                    Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 18,
                        vertical: 8,
                      ),
                      child: Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(20),
                        decoration: BoxDecoration(
                          color: Colors.green.shade50,
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: Colors.green.shade200),
                        ),
                        child: Column(
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.end,
                              children: [
                                InkWell(
                                  onTap: () async {
                                    if (mounted) {
                                      setState(() {
                                        recordingNotifier.clearRecording();
                                        ref.invalidate(
                                          recordingProviderProvider,
                                        );
                                      });
                                    }
                                  },
                                  child: Container(
                                    padding: const EdgeInsets.all(4),
                                    decoration: BoxDecoration(
                                      color: Colors.red.shade100,
                                      borderRadius: BorderRadius.circular(20),
                                    ),
                                    child: Icon(
                                      Icons.close,
                                      size: 20,
                                      color: Colors.red.shade700,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            const Icon(
                              Icons.audiotrack,
                              size: 48,
                              color: Colors.green,
                            ),
                            const SizedBox(height: 8),
                            const Text(
                              'Recording Ready',
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                                color: Colors.green,
                              ),
                            ),
                            const SizedBox(height: 16),
                            if (recordingState.totalDuration.inMilliseconds >
                                0) ...[
                              Slider(
                                value:
                                    recordingState
                                                .totalDuration
                                                .inMilliseconds >
                                            0
                                        ? recordingState
                                                .currentPosition
                                                .inMilliseconds /
                                            recordingState
                                                .totalDuration
                                                .inMilliseconds
                                        : 0.0,
                                onChanged: recordingNotifier.seekTo,
                                activeColor: Colors.green,
                                inactiveColor: Colors.green.shade200,
                              ),
                              Padding(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 16,
                                ),
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      _formatDuration(
                                        recordingState.currentPosition,
                                      ),
                                      style: TextStyle(
                                        color: Colors.grey.shade600,
                                      ),
                                    ),
                                    Text(
                                      _formatDuration(
                                        recordingState.totalDuration,
                                      ),
                                      style: TextStyle(
                                        color: Colors.grey.shade600,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                            const SizedBox(height: 16),

                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                SizedBox(
                                  width: 64,
                                  height: 64,
                                  child: ElevatedButton(
                                    onPressed:
                                        () => recordingNotifier.playPause(),
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: Colors.green,
                                      foregroundColor: Colors.white,
                                      shape: const CircleBorder(),
                                      padding: const EdgeInsets.all(16),
                                    ),
                                    child: Icon(
                                      recordingState.isPlaying
                                          ? Icons.pause
                                          : Icons.play_arrow,
                                      size: 32,
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 16),
                                SizedBox(
                                  width: 48,
                                  height: 48,
                                  child: ElevatedButton(
                                    onPressed:
                                        () => recordingNotifier.stopPlaying(),
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: Colors.grey,
                                      foregroundColor: Colors.white,
                                      shape: const CircleBorder(),
                                      padding: const EdgeInsets.all(12),
                                    ),
                                    child: const Icon(Icons.stop, size: 24),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ],
              ),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 24, vertical: 40),
                child: PrimaryButton(
                  isLoading: ref.watch(feedNotifierProvider) is AsyncLoading,
                  title: 'Share',
                  onClick: () async {
                    // textController.dispose();
                    final notifier = ref.read(shareFormProvider.notifier);
                    if (widget.isFromNewChat) {
                      context.navigateAndReplace(ChatDetailPage());
                      // ✅ CASE 1: Group Chat
                    } else if (widget.isFromGroupChat &&
                        widget.groupId != null) {
                      if (audioPath != null)
                        notifier.updateAudioFile(audioPath);
                      final choice = await _showSendChoiceDialog(context);
                      if (choice == 'now') {
                        _textFocusNode.unfocus();
                        ref.read(feedNotifierProvider.notifier).share();
                      } else if (choice == 'schedule') {
                        _textFocusNode.unfocus();
                        final now = DateTime.now();
                        final roundedNow = now.add(Duration(minutes: 1));
                        DatePicker.showDateTimePicker(
                          context,
                          showTitleActions: true,
                          minTime: roundedNow,
                          onConfirm: (dateTime) {
                            setState(() => selectedDateTime = dateTime);
                            notifier.updateScheduledAt(dateTime);
                            ref.read(feedNotifierProvider.notifier).share();
                          },
                          currentTime: roundedNow,
                        );
                      }
                      // ✅ CASE 2: Contact Chat
                    } else if (widget.isFromContactPage &&
                        widget.userId != null) {
                      if (audioPath != null)
                        notifier.updateAudioFile(audioPath);
                      final choice = await _showSendChoiceDialog(context);
                      if (choice == 'now') {
                        _textFocusNode.unfocus();
                        ref.read(feedNotifierProvider.notifier).share();
                      } else if (choice == 'schedule') {
                        _textFocusNode.unfocus();
                        final now = DateTime.now();
                        final roundedNow = now.add(Duration(minutes: 1));

                        DatePicker.showDateTimePicker(
                          context,
                          showTitleActions: true,
                          minTime: roundedNow,
                          onConfirm: (dateTime) {
                            setState(() => selectedDateTime = dateTime);
                            notifier.updateScheduledAt(dateTime);
                            ref.read(feedNotifierProvider.notifier).share();
                          },
                          currentTime: roundedNow,
                        );
                      }
                      // ✅ OTHER CASES
                    } else {
                      final text = textController.text.trim();
                      ref
                          .read(feedNotifierProvider.notifier)
                          .feedShare(text, audioPath);
                    }
                  },

                  // onClick: () {

                  //   if (widget.isFromNewChat) {
                  //     context.navigateAndReplace(ChatDetailPage());
                  //   } else if (widget.isFromGroupChat) {
                  //     if (widget.groupId != null) {
                  //       if (audioPath != null) {
                  //         notifier.updateAudioFile(audioPath);
                  //       }
                  //       ref.read(feedNotifierProvider.notifier).share();
                  //     }
                  //   } else if (widget.isFromContactPage) {
                  //     if (widget.userId != null) {
                  //       if (audioPath != null) {
                  //         notifier.updateAudioFile(audioPath);
                  //       }
                  //       ref.read(feedNotifierProvider.notifier).share();
                  //     }
                  //   } else {
                  //     final text = textController.text.trim();
                  //     ref.read(feedNotifierProvider.notifier).feedShare(text, audioPath);
                  //   }
                  // },
                ),
              ),
              33.verticalSpace,
            ],
          ),
        ),
      ),
    );
  }
}
