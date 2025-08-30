import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:malak/core/utils/appbutton.dart';
import 'package:malak/core/utils/colors.dart';
import 'package:malak/core/utils/navigation.dart';
import 'package:malak/features/home_features/home_pages/notifier/Provider/recoording_provider.dart';
import 'package:malak/features/home_features/home_pages/notifier/feed_notifier.dart';
import 'package:malak/features/home_features/contacts/notifier/provider/sharing_provider.dart';

class RecordingPopupContent extends ConsumerStatefulWidget {
  final int? userId;
  final String? groupId;
  RecordingPopupContent({Key? key, this.groupId, this.userId}) : super(key: key);
  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _RecordingPopupContentState();
}

class _RecordingPopupContentState extends ConsumerState<RecordingPopupContent> {
  final FocusNode _focusNode = FocusNode();
  final TextEditingController messageController = TextEditingController();
  String _formatDuration(Duration duration) {
    String twoDigits(int n) => n.toString().padLeft(2, '0');
    final minutes = twoDigits(duration.inMinutes.remainder(60));
    final seconds = twoDigits(duration.inSeconds.remainder(60));
    return '$minutes:$seconds';
  }

  @override
  Widget build(BuildContext context) {
    final notifier = ref.read(shareFormProvider.notifier);
    final recordingState = ref.watch(recordingProviderProvider);
    final recordingNotifier = ref.read(recordingProviderProvider.notifier);
    return SingleChildScrollView(
      child: ConstrainedBox(
        constraints: BoxConstraints(
          maxWidth: MediaQuery.of(context).size.width - 32,
          maxHeight: MediaQuery.of(context).size.height * 0.8,
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 11),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (recordingState.audioPath == null) ...[
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    InkWell(
                      onTap: () {
                        context.pop();
                      },
                      child: Container(
                        padding: const EdgeInsets.all(4),
                        decoration: BoxDecoration(
                          color: Colors.red.shade100,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Icon(Icons.close, size: 20, color: Colors.red.shade700),
                      ),
                    ),
                  ],
                ),
              ],
              if (recordingState.audioPath == null) ...[SizedBox(height: 5)],
              if (recordingState.audioPath == null) ...[
                DottedBorder(
                  color: MalakColors.primary,
                  strokeWidth: 4,
                  dashPattern: [7, 7],
                  borderType: BorderType.RRect,
                  radius: Radius.circular(16),
                  child: Container(
                    width:
                        MediaQuery.of(context).size.width > 350
                            ? 322
                            : MediaQuery.of(context).size.width - 64,
                    padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 18),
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
                                recordingState.isRecording ? Icons.mic : Icons.mic_none,
                                size: 48,
                                color: recordingState.isRecording ? Colors.red : Colors.grey,
                              ),
                              const SizedBox(height: 8),
                              Text(
                                recordingState.isRecording ? 'Recording...' : 'Ready to Record',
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
                          width: double.infinity,
                          child: ElevatedButton(
                            onPressed: () {
                              recordingNotifier.toggleRecording();
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor:
                                  recordingState.isRecording ? Colors.red : Colors.blue,
                              foregroundColor: Colors.white,
                              padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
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
                                  recordingState.isRecording ? 'Stop Recording' : 'Start Recording',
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
              ],
              if (recordingState.audioPath != null) ...[
                Container(
                  width:
                      MediaQuery.of(context).size.width > 350
                          ? 312
                          : MediaQuery.of(context).size.width - 64,
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 7),
                  margin: const EdgeInsets.only(top: 16),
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
                            onTap: () {
                              recordingNotifier.clearRecording();
                              ref.invalidate(recordingProviderProvider);
                            },
                            child: Container(
                              padding: const EdgeInsets.all(4),
                              decoration: BoxDecoration(
                                color: Colors.red.shade100,
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: Icon(Icons.close, size: 20, color: Colors.red.shade700),
                            ),
                          ),
                        ],
                      ),
                      const Icon(Icons.audiotrack, size: 48, color: Colors.green),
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
                      if (recordingState.totalDuration.inMilliseconds > 0) ...[
                        Slider(
                          value:
                              recordingState.totalDuration.inMilliseconds > 0
                                  ? recordingState.currentPosition.inMilliseconds /
                                      recordingState.totalDuration.inMilliseconds
                                  : 0.0,
                          onChanged: recordingNotifier.seekTo,
                          activeColor: Colors.green,
                          inactiveColor: Colors.green.shade200,
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              _formatDuration(recordingState.currentPosition),
                              style: TextStyle(color: Colors.grey.shade600),
                            ),
                            Text(
                              _formatDuration(recordingState.totalDuration),
                              style: TextStyle(color: Colors.grey.shade600),
                            ),
                          ],
                        ),
                      ],
                      const SizedBox(height: 16),
                      SizedBox(
                        width:
                            MediaQuery.of(context).size.width > 350
                                ? 250
                                : MediaQuery.of(context).size.width - 100,
                        child: ElevatedButton(
                          onPressed: () => recordingNotifier.playPause(),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.green,
                            foregroundColor: Colors.white,
                            shape: const CircleBorder(),
                            padding: const EdgeInsets.all(16),
                          ),
                          child: Icon(
                            recordingState.isPlaying ? Icons.pause : Icons.play_arrow,
                            size: 32,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 18),
                TextFormField(
                  textInputAction: TextInputAction.done,
                  controller: messageController,
                  focusNode: _focusNode,

                  style: TextStyle(
                    height: 1.8,
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w600,
                    color: MalakColors.primary,
                  ),
                  maxLines: 1,
                  cursorColor: MalakColors.primary,
                  decoration: InputDecoration(
                    fillColor: MalakColors.filledColor,
                    filled: true,
                    hintText: 'Type your message...',
                    hintStyle: TextStyle(
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w600,
                      color: const Color(0xFFAAC4CC),
                    ),
                    border: InputBorder.none,
                  ),
                ),
                SizedBox(height: 18),
                PrimaryButton(
                  title: 'Send Message',
                  onClick: () {
                    final audio = ref.read(recordingProviderProvider);
                    if (audio.audioPath != null) {
                      notifier.updateAudioFile(audio.audioPath.toString());
                    }
                    if (messageController.text.isNotEmpty) {
                      final text = messageController.text.trim();
                      notifier.updateMessage(text);
                    }
                    if (widget.groupId != null) {
                      notifier.updateGroupId(widget.groupId!);
                      notifier.updateIsGroupMessage(1);
                    }
                    if (widget.userId != null) {
                      notifier.updateUserId(widget.userId!);
                      notifier.updateIsGroupMessage(0);
                    }
                    ref.read(feedNotifierProvider.notifier).share(isChatOrGroup: true);
                    messageController.clear();
                    FocusScope.of(context).unfocus();
                    context.pop();
                  },
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
