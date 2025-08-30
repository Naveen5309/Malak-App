import 'dart:math';
import 'package:audioplayers/audioplayers.dart';
import 'package:malak/features/home_features/home_pages/model/recording_model.dart.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:path_provider/path_provider.dart';
import 'package:record/record.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
part 'recoording_provider.g.dart';

@riverpod
class RecordingProvider extends _$RecordingProvider {
  AudioRecorder? _audioRecorder;
  AudioPlayer? _audioPlayer;

  @override
  RecordingState build() {
    _audioRecorder = AudioRecorder();
    _audioPlayer = AudioPlayer();
    _setupAudioPlayer();
    return RecordingState.initial();
  }

  void _setupAudioPlayer() {
    _audioPlayer?.onPositionChanged.listen((position) {
      state = state.copyWith(currentPosition: position);
    });

    _audioPlayer?.onDurationChanged.listen((duration) {
      state = state.copyWith(totalDuration: duration);
    });

    _audioPlayer?.onPlayerStateChanged.listen((playerState) {
      state = state.copyWith(isPlaying: playerState == PlayerState.playing);
    });
  }

  String _generateRandomId() {
    const chars = 'abcdefghijklmnopqrstuvwxyz0123456789';
    final random = Random();
    return List.generate(10, (index) => chars[random.nextInt(chars.length)]).join();
  }

  Future<void> toggleRecording() async {
    if (!state.isRecording) {
      final status = await Permission.microphone.request();
      if (status == PermissionStatus.granted) {
        state = state.copyWith(isRecording: true);
        await _startRecording();
      } else {
        throw Exception('Microphone permission not granted');
      }
    } else {
      await _stopRecording();
      state = state.copyWith(isRecording: false);
    }
  }

  Future<void> setAudioFromUrl(String audioUrl) async {
    try {
      await _audioPlayer?.stop();
      state = state.copyWith(audioPath: audioUrl, currentPosition: Duration.zero, isPlaying: false);

      // Pre-load the audio to get duration
      await _audioPlayer?.setSource(UrlSource(audioUrl));
    } catch (e) {
      print('Failed to set audio from URL: $e');
    }
  }

  Future<void> _startRecording() async {
    String filePath = await getApplicationDocumentsDirectory().then(
      (value) => '${value.path}/${_generateRandomId()}.wav',
    );
    await _audioRecorder?.start(const RecordConfig(encoder: AudioEncoder.wav), path: filePath);
  }

  Future<void> _stopRecording() async {
    String? path = await _audioRecorder?.stop();
    state = state.copyWith(audioPath: path);
  }

  Future<void> playPause() async {
    if (state.audioPath == null) return;

    if (state.isPlaying) {
      await _audioPlayer?.pause();
    } else {
      if (state.audioPath!.startsWith('http')) {
        await _audioPlayer?.play(UrlSource(state.audioPath!));
      } else {
        await _audioPlayer?.play(DeviceFileSource(state.audioPath!));
      }
    }
  }

  Future<void> stopPlaying() async {
    await _audioPlayer?.stop();
    await _safeSeekToStart();
  }

  void seekTo(double value) {
    final position = Duration(milliseconds: (value * state.totalDuration.inMilliseconds).round());
    _audioPlayer?.seek(position);
  }

  Future<void> clearRecording() async {
    await _audioPlayer?.stop();
    await _safeSeekToStart();

    state = RecordingState.initial();
  }

  Future<void> _safeSeekToStart() async {
    try {
      if (state.totalDuration != Duration.zero) {
        await _audioPlayer?.seek(Duration.zero);
      }
    } catch (e) {
      print('Seek failed: $e');
    }
  }

  void dispose() {
    _audioPlayer?.dispose();
    _audioRecorder?.dispose();
  }
}
