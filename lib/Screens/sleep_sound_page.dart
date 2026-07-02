import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';
import 'package:myqoutes/Screens/sound_player_page.dart';

class sleepListPage extends StatefulWidget {
  const sleepListPage({super.key});

  @override
  State<sleepListPage> createState() => _sleepListPageState();
}

class _sleepListPageState extends State<sleepListPage> {
  @override
  final AudioPlayer player = AudioPlayer();
  final List<SoundTrack> listSounds = [
    const SoundTrack(
      title: 'Astral resonance for sleep',
      path: 'assets/sounds/sleep/Astral resonance for sleep.mp3',
      duration: '',
    ),
    const SoundTrack(
      title: 'Gentle Rainfall',
      path: 'assets/sounds/sleep/Gentle Rainfall.mp3',
      duration: '',
    ),
    const SoundTrack(
      title: 'Night forest with frogs',
      path: 'assets/sounds/sleep/Night forest with frogs.mp3',
      duration: '',
    ),
    const SoundTrack(
      title: 'Ridgemeny loch',
      path: 'assets/sounds/sleep/Ridgemeny loch.mp3',
      duration: '',
    ),
    const SoundTrack(
      title: 'Rlaxation and sleep',
      path: 'assets/sounds/sleep/Rlaxation and sleep.mp3',
      duration: '',
    ),
    const SoundTrack(
      title: 'Slrathna sleep water',
      path: 'assets/sounds/sleep/Slrathna sleep water.mp3',
      duration: '',
    ),
    const SoundTrack(
      title: 'Snoring sound effect',
      path: 'assets/sounds/sleep/Snoring sound effect.mp3',
      duration: '',
    ),
    const SoundTrack(
      title: 'Soykhaler sunset horizon',
      path: 'assets/sounds/sleep/Soykhaler sunset horizon.mp3',
      duration: '',
    ),
    const SoundTrack(
      title: 'Universfield relaxing rain',
      path: 'assets/sounds/sleep/Universfield relaxing rain.mp3',
      duration: '',
    ),
    const SoundTrack(
      title: 'Wasave relaxing',
      path: 'assets/sounds/sleep/Wasave relaxing.mp3',
      duration: '',
    ),
    const SoundTrack(
      title: 'Yo tu chillin',
      path: 'assets/sounds/sleep/Yo tu chillin.mp3',
      duration: '',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF4C1D95),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, color: Colors.white),
          onPressed: () => Navigator.pop(context), // Added back navigation
        ),
        title: const Text(
          'Sleep well',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 24,
          ),
        ),
        centerTitle: true,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        itemCount: listSounds.length,
        itemBuilder: (context, index) {
          final sound = listSounds[index];

          return Container(
            margin: const EdgeInsets.only(bottom: 16),
            decoration: BoxDecoration(
              color: const Color(0xFF1A237E),
              borderRadius: BorderRadius.circular(20),
            ),
            child: ListTile(
              contentPadding:
                  const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
              leading: const Icon(
                Icons.audiotrack_rounded,
                color: Colors.white70,
              ),
              title: Text(
                sound.title,
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 18,
                ),
              ),
              subtitle: Text(
                sound.duration,
                style: const TextStyle(
                  color: Colors.white60,
                  fontSize: 14,
                ),
              ),
              trailing: Container(
                padding: const EdgeInsets.all(6),
                decoration: const BoxDecoration(
                  color: Colors.white24,
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.play_arrow_rounded,
                  color: Colors.white,
                  size: 24,
                ),
              ),
              // onTap: () async {
              //   await player.stop(); // stop previous sound
              // await player
              //     .play(AssetSource(sound.path.replaceFirst('assets/', '')));
              //  },
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => PlayerScreen(sound: sound),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}
