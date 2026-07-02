import 'package:flutter/material.dart';
import 'package:audioplayers/audioplayers.dart';

class SoundTrack {
  final String title;
  final String path;
  final String duration;

  const SoundTrack({
    required this.title,
    required this.path,
    required this.duration,
  });
}

class PlayerScreen extends StatefulWidget {
  final SoundTrack sound;

  const PlayerScreen({super.key, required this.sound});

  @override
  State<PlayerScreen> createState() => _PlayerScreenState();
}

class _PlayerScreenState extends State<PlayerScreen> {
  final AudioPlayer player = AudioPlayer();

  PlayerState _playerState = PlayerState.stopped;
  Duration _duration = Duration.zero;
  Duration _position = Duration.zero;
  double _volume = 1.0;

  @override
  void initState() {
    super.initState();
    _initAudioListeners();
    playSound();
  }

  void _initAudioListeners() {
    // Listen to playback state changes (playing, paused, stopped)
    player.onPlayerStateChanged.listen((state) {
      if (mounted) setState(() => _playerState = state);
    });

    // Listen to total audio duration
    player.onDurationChanged.listen((newDuration) {
      if (mounted) setState(() => _duration = newDuration);
    });

    // Listen to current audio position updates
    player.onPositionChanged.listen((newPosition) {
      if (mounted) setState(() => _position = newPosition);
    });
  }

  void playSound() async {
    await player.play(
      AssetSource(widget.sound.path.replaceFirst('assets/', '')),
    );
  }

  // Helper to format Duration into MM:SS format
  String _formatDuration(Duration duration) {
    String twoDigits(int n) => n.toString().padLeft(2, '0');
    final minutes = twoDigits(duration.inMinutes.remainder(60));
    final seconds = twoDigits(duration.inSeconds.remainder(60));
    return "$minutes:$seconds";
  }

  @override
  void dispose() {
    player.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isPlaying = _playerState == PlayerState.playing;

    return Scaffold(
      backgroundColor: Color(0xFF3F23A5).withOpacity(0.8),
      appBar: AppBar(
        title: Text(
          widget.sound.title,
        ),
        foregroundColor: Colors.white,
        backgroundColor: Color(0xFF3F23A5),
      ),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Spacer(),
            const Icon(Icons.music_note, size: 100, color: Colors.white),
            const SizedBox(height: 20),
            Text(
              isPlaying ? "Playing..." : "Paused",
              style: const TextStyle(color: Colors.white, fontSize: 18),
            ),
            const Spacer(),

            // Volume Control Slider
            Row(
              children: [
                const Icon(Icons.volume_down, color: Colors.white70),
                Expanded(
                  child: Slider(
                    value: _volume,
                    activeColor: Colors.white,
                    inactiveColor: Colors.grey,
                    onChanged: (value) async {
                      setState(() => _volume = value);
                      await player.setVolume(value);
                    },
                  ),
                ),
                const Icon(Icons.volume_up, color: Colors.white70),
              ],
            ),
            const SizedBox(height: 20),

            // Progress Bar & Duration Labels
            Column(
              children: [
                Slider(
                  min: 0,
                  max: _duration.inMilliseconds.toDouble(),
                  value: _position.inMilliseconds
                      .toDouble()
                      .clamp(0, _duration.inMilliseconds.toDouble()),
                  activeColor: Colors.white,
                  inactiveColor: Colors.grey,
                  onChanged: (value) async {
                    final position = Duration(milliseconds: value.toInt());
                    await player.seek(position);
                  },
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(_formatDuration(_position),
                          style: const TextStyle(color: Colors.white70)),
                      Text(_formatDuration(_duration),
                          style: const TextStyle(color: Colors.white70)),
                    ],
                  ),
                ),
              ],
            ),

            const SizedBox(height: 20),

            // Play/Pause Control Button
            IconButton(
              iconSize: 64,
              icon: Icon(isPlaying
                  ? Icons.pause_circle_filled
                  : Icons.play_circle_filled),
              color: Colors.white,
              onPressed: () async {
                if (isPlaying) {
                  await player.pause();
                } else {
                  await player.resume();
                }
              },
            ),

            const Spacer(),
          ],
        ),
      ),
    );
  }
}
