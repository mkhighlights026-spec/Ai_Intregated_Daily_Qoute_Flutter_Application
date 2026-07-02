import 'dart:async';

import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';

class RelaxScreen extends StatefulWidget {
  const RelaxScreen({super.key});

  @override
  State<RelaxScreen> createState() => _RelaxScreenState();
}

class _RelaxScreenState extends State<RelaxScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  final AudioPlayer _player = AudioPlayer();

  bool isRunning = false;
  bool isInhale = true;
  Timer? _timer;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 4),
    );

    _animation = Tween<double>(begin: 100, end: 200).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );
  }

  void startBreathing() {
    setState(() {
      isRunning = true;
    });

    runCycle();
  }

  void runCycle() {
    if (!isRunning) return;

    // INHALE
    setState(() => isInhale = true);
    _controller.forward(from: 0);
    _playSound("assets/sounds/inhale.mp3");

    _timer = Timer(const Duration(seconds: 4), () {
      if (!isRunning) return;

      // EXHALE
      setState(() => isInhale = false);
      _controller.reverse(from: 1);
      _playSound("assets/sounds/exhale.mp3");

      _timer = Timer(const Duration(seconds: 6), () {
        runCycle(); // repeat loop
      });
    });
  }

  void stopBreathing() {
    setState(() {
      isRunning = false;
    });

    _timer?.cancel();
    _controller.stop();
  }

  Future<void> _playSound(String path) async {
    await _player.play(AssetSource(path.replaceFirst("assets/", "")));
  }

  @override
  void dispose() {
    _timer?.cancel();
    _controller.dispose();
    _player.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: Text(
          "Clam Down",
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      backgroundColor: const Color(0xFF4C1D95),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            AnimatedBuilder(
              animation: _animation,
              builder: (context, child) {
                return Container(
                  width: _animation.value,
                  height: _animation.value,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.white.withOpacity(0.2),
                  ),
                  child: const Center(
                    child: Icon(
                      Icons.self_improvement,
                      color: Colors.white,
                      size: 40,
                    ),
                  ),
                );
              },
            ),
            const SizedBox(height: 40),
            Text(
              isInhale ? "Inhale" : "Exhale",
              style: const TextStyle(
                color: Colors.white,
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 40),
            ElevatedButton(
              onPressed: isRunning ? stopBreathing : startBreathing,
              child: Text(
                isRunning ? "Stop" : "Start",
                style: TextStyle(color: Colors.white),
              ),
              style: ElevatedButton.styleFrom(
                  backgroundColor: Color(0xFF5B2EFF).withOpacity(0.5)),
            )
          ],
        ),
      ),
    );
  }
}
