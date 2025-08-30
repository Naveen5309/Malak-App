class RecordingState {
  final bool isRecording;
  final bool isPlaying;
  final String? audioPath;
  final Duration currentPosition;
  final Duration totalDuration;

  RecordingState({
    required this.isRecording,
    required this.isPlaying,
    required this.audioPath,
    required this.currentPosition,
    required this.totalDuration,
  });

  RecordingState copyWith({
    bool? isRecording,
    bool? isPlaying,
    String? audioPath,
    // bool audioPathExplicitlyNull = false,
    Duration? currentPosition,
    Duration? totalDuration,
  }) {
    return RecordingState(
      isRecording: isRecording ?? this.isRecording,
      isPlaying: isPlaying ?? this.isPlaying,
      audioPath: audioPath ?? this.audioPath,
      // audioPath: audioPathExplicitlyNull ? null : (audioPath ?? this.audioPath),
      currentPosition: currentPosition ?? this.currentPosition,
      totalDuration: totalDuration ?? this.totalDuration,
    );
  }

  static RecordingState initial() {
    return RecordingState(
      isRecording: false,
      isPlaying: false,
      audioPath: null,
      currentPosition: Duration.zero,
      totalDuration: Duration.zero,
    );
  }
}
// class Recording {
//   final String id;
//   final String filePath;

//   Recording({required this.id, required this.filePath});
// }
