import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';
import 'package:myqoutes/Screens/sound_player_page.dart';

class MeditationListPage extends StatefulWidget {
  const MeditationListPage({super.key});

  @override
  State<MeditationListPage> createState() => _MeditationListPageState();
}

class _MeditationListPageState extends State<MeditationListPage> {
  final AudioPlayer player = AudioPlayer();
  final List<SoundTrack> listSounds = [
    const SoundTrack(
      title: 'Leberch Meditation-1',
      path: 'assets/sounds/meditation/Leberch Meditation-1.mp3',
      duration: '',
    ),
    const SoundTrack(
      title: 'Leberch Meditation-2',
      path: 'assets/sounds/meditation/Leberch Meditation-2.mp3',
      duration: '',
    ),
    const SoundTrack(
      title: 'Leberch Meditation-3',
      path: 'assets/sounds/meditation/Leberch Meditation-3.mp3',
      duration: '',
    ),
    const SoundTrack(
      title: 'Meditation-1',
      path: 'assets/sounds/meditation/Meditation-1.mp3',
      duration: '',
    ),
    const SoundTrack(
      title: 'Mondamusic Meditation',
      path: 'assets/sounds/meditation/Mondamusic Meditation.mp3',
      duration: '',
    ),
    const SoundTrack(
      title: 'Nastelbom Meditation',
      path: 'assets/sounds/meditation/Nastelbom Meditation.mp3',
      duration: '',
    ),
    const SoundTrack(
      title: 'Playstarz Meditation',
      path: 'assets/sounds/meditation/Playstarz Meditation.mp3',
      duration: '',
    ),
    const SoundTrack(
      title: 'Quietphase Meditation',
      path: 'assets/sounds/meditation/Quietphase Meditation.mp3',
      duration: '',
    ),
    const SoundTrack(
      title: 'Sigmamusicart Meditation',
      path: 'assets/sounds/meditation/Sigmamusicart Meditation.mp3',
      duration: '',
    ),
    const SoundTrack(
      title: 'Starostin Meditation',
      path: 'assets/sounds/meditation/Starostin Meditation.mp3',
      duration: '',
    ),
    const SoundTrack(
      title: 'The Mountain Meditation',
      path: 'assets/sounds/meditation/The Mountain Meditation.mp3',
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
          'Meditation',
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
