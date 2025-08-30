import 'dart:async';
import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

import 'package:malak/core/utils/baseUrl.dart';
import 'package:malak/core/utils/colors.dart';

class AudioPlayerBubble extends ConsumerStatefulWidget {
  final String audioUrl;
  const AudioPlayerBubble({Key? key, required this.audioUrl}) : super(key: key);

  @override
  ConsumerState<AudioPlayerBubble> createState() => _AudioPlayerBubbleState();
}

class _AudioPlayerBubbleState extends ConsumerState<AudioPlayerBubble> {
  bool _isLoading = false;
  late AudioPlayer _player;
  bool _isPlaying = false;
  bool _isLooping = false;
  // bool _isInitialized = false;
  bool _hasError = false;

  // Duration _current = Duration.zero;
  Duration _total = Duration.zero;

  bool isLiked = false;
  var totalLikes = 0;

  @override
  void initState() {
    super.initState();
    _player = AudioPlayer();
    _setupAudioPlayer();
  }

  void _setupAudioPlayer() {
    _player.onPlayerStateChanged.listen((state) {
      if (mounted) {
        setState(() {
          _isPlaying = state == PlayerState.playing;
          _hasError = false; // Reset error state on state change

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
        setState(() {});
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
        setState(() {
          _isPlaying = false;
        });

        if (_isLooping) {
          _playAudio();
        } else {
          _player.seek(Duration.zero);
        }
      }
    });
  }

  void _togglePlayPause() async {
    if (_isPlaying) {
      await _player.pause();
      return;
    }

    await _playAudio();
  }

  Future<void> _playAudio() async {
    setState(() {
      _isLoading = true;
      _hasError = false;
    });

    try {
      final fullUrl = "${AppUrls.imageBaseUrl}${widget.audioUrl}";
      final parsedUri = Uri.tryParse(fullUrl);

      if (parsedUri == null || !parsedUri.isAbsolute) {
        debugPrint("Invalid URL: $fullUrl");
        throw Exception("Invalid audio URL");
      }

      await _player
          .setSource(UrlSource(fullUrl))
          .timeout(
            Duration(seconds: 15),
            onTimeout: () {
              throw TimeoutException('Audio load timeout ');
            },
          );

      await _player.resume();
    } catch (e) {
      debugPrint("Error playing audio: $e");
      setState(() {
        _hasError = true;
        _isLoading = false;
      });

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text("Audio playback failed: ${e.toString()}"),
            backgroundColor: Colors.red,
          ),
        );
      }
    } finally {
      if (mounted && !_hasError) {
        setState(() => _isLoading = false);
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

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 2, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          SizedBox(width: 2),
          if (_isLoading) ...[
            SizedBox(
              height: 22,
              width: 22,
              child: CircularProgressIndicator(
                strokeWidth: 3,
                valueColor: AlwaysStoppedAnimation<Color>(MalakColors.primary),
              ),
            ),
          ] else ...[
            GestureDetector(
              onTap: _togglePlayPause,
              child: _buildPlayPauseIcon(),
            ),
          ],
          SizedBox(width: 4),
          Text(
            formatDuration(_total),
            style: TextStyle(
              color: _hasError ? Colors.red : Colors.black,
              fontSize: 12.sp,
            ),
          ),
          SizedBox(width: 8),
          SvgPicture.asset(
            "assets/images/sound.svg",
            width: 99,
            // color: _hasError ? Colors.red : null,
          ),
          SizedBox(width: 4),
        ],
      ),
    );
  }

  Widget _buildPlayPauseIcon() {
    return Container(
      height: 22.h,
      width: 22.w,
      child: Image.asset(
        _isPlaying ? 'assets/images/ic_pause.png' : 'assets/images/ic_play.png',
        height: 30.h,
        width: 30.w,
        color: _hasError ? Colors.red : MalakColors.primary,
        errorBuilder: (context, error, stackTrace) {
          debugPrint("Asset loading failed: $error");
          return Icon(
            _isPlaying ? Icons.pause_circle_filled : Icons.play_circle_filled,
            size: 30.r,
            color: _hasError ? Colors.red : MalakColors.primary,
          );
        },
      ),
    );
  }
}
// import 'dart:async';
// import 'package:audioplayers/audioplayers.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:flutter_svg/flutter_svg.dart';

// import 'package:malak/core/utils/baseUrl.dart';
// import 'package:malak/core/utils/colors.dart';

// class AudioPlayerBubble extends ConsumerStatefulWidget {
//   final String audioUrl;
//   const AudioPlayerBubble({Key? key, required this.audioUrl}) : super(key: key);

//   @override
//   ConsumerState<AudioPlayerBubble> createState() => _AudioPlayerBubbleState();
// }

// class _AudioPlayerBubbleState extends ConsumerState<AudioPlayerBubble> {
//   bool _isLoading = false; // Changed from true to false
//   late AudioPlayer _player;
//   bool _isPlaying = false;
//   bool _isLooping = false;
//   bool _isInitialized = false; // Add this flag

//   Duration _current = Duration.zero;
//   Duration _total = Duration.zero;

//   bool isLiked = false;
//   var totalLikes = 0;

//   @override
//   void initState() {
//     super.initState();
//     _player = AudioPlayer();
//     _setupAudioPlayer();
//   }

//   void _setupAudioPlayer() {
//     _player.onPlayerStateChanged.listen((state) {
//       if (mounted) {
//         setState(() {
//           _isPlaying = state == PlayerState.playing;
//           if (state == PlayerState.playing ||
//               state == PlayerState.paused ||
//               state == PlayerState.stopped) {
//             _isLoading = false;
//           }
//         });
//       }
//     });

//     _player.onPositionChanged.listen((pos) {
//       if (mounted) {
//         setState(() {
//           _current = pos;
//         });
//       }
//     });

//     _player.onDurationChanged.listen((dur) {
//       if (mounted && dur != null) {
//         setState(() {
//           _total = dur;
//           _isLoading = false;
//           _isInitialized = true;
//         });
//       }
//     });

//     _player.onPlayerComplete.listen((_) {
//       if (mounted) {
//         if (_isLooping) {
//           _player.seek(Duration.zero);
//           _player.resume();
//           setState(() {
//             _current = Duration.zero;
//           });
//         } else {
//           setState(() {
//             _isPlaying = false;
//             _current = Duration.zero;
//           });
//           _player.seek(Duration.zero);
//         }
//       }
//     });
//   }

//   void _togglePlayPause() async {
//     if (_isPlaying) {
//       await _player.pause();
//       return;
//     }

//     setState(() => _isLoading = true);

//     try {
//       final fullUrl = "${AppUrls.imageBaseUrl}${widget.audioUrl}";
//       final parsedUri = Uri.tryParse(fullUrl);
//       if (parsedUri == null || !parsedUri.isAbsolute) {
//         debugPrint("Invalid URL: $fullUrl");
//         setState(() => _isLoading = false);
//         return;
//       }

//       // Only set source if not already initialized
//       if (!_isInitialized) {
//         await _player
//             .setSource(UrlSource(fullUrl))
//             .timeout(
//               Duration(seconds: 10),
//               onTimeout: () {
//                 throw TimeoutException('Audio load timeout');
//               },
//             );
//       }

//       await _player.resume();
//     } catch (e) {
//       debugPrint("Error playing audio: $e");
//       if (mounted) {
//         ScaffoldMessenger.of(
//           context,
//         ).showSnackBar(SnackBar(content: Text("Audio playback failed")));
//       }
//     } finally {
//       if (mounted) setState(() => _isLoading = false);
//     }
//   }

//   String formatDuration(Duration d) {
//     final minutes = d.inMinutes.remainder(60);
//     final seconds = d.inSeconds.remainder(60);
//     return "${minutes.toString().padLeft(2, '0')}:${seconds.toString().padLeft(2, '0')}";
//   }

//   @override
//   void dispose() {
//     _player.dispose();
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       padding: const EdgeInsets.symmetric(horizontal: 2, vertical: 8),
//       decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12)),
//       child: Row(
//         mainAxisSize: MainAxisSize.min,
//         children: [
//           // Show loading indicator when loading
//           if (_isLoading) ...[
//             SizedBox(
//               height: 30,
//               width: 30,
//               child: CircularProgressIndicator(
//                 strokeWidth: 3,
//                 valueColor: AlwaysStoppedAnimation<Color>(Colors.blue),
//               ),
//             ),
//           ] else ...[
//             // Play/Pause button with fallback
//             InkWell(onTap: _togglePlayPause, child: _buildPlayPauseIcon()),
//           ],
//           SizedBox(width: 8), // Add spacing
//           Text(formatDuration(_total)),
//           SizedBox(width: 8), // Add spacing
//           SvgPicture.asset("assets/images/sound.svg",width: 111,),
//         ],
//       ),
//     );
//   }

//   Widget _buildPlayPauseIcon() {
//     // Try to load asset image first, fallback to icon if asset fails
//     return Container(
//       height: 48.h,
//       width: 48.w,
//       child: Image.asset(
//         _isPlaying ? 'assets/images/ic_pause.png' : 'assets/images/ic_play.png',
//         height: 44.h,
//         width: 44.w,
//         color: MalakColors.primary,
//         errorBuilder: (context, error, stackTrace) {
//           // Fallback to Material Icons if asset loading fails
//           return Icon(
//             _isPlaying ? Icons.pause_circle_filled : Icons.play_circle_filled,
//             size: 56.r,
//             color: Colors.blue,
//           );
//         },
//       ),
//     );
//   }
// }
