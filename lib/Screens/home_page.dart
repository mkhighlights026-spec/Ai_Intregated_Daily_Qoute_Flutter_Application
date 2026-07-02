import 'package:flutter/material.dart';
import 'package:myqoutes/Screens/AI_chat_screen.dart';
import 'package:myqoutes/Screens/meditation_list_page.dart';
import 'package:myqoutes/Screens/relax_your_self_page.dart';
import 'package:myqoutes/Screens/sleep_sound_page.dart';
import 'package:myqoutes/Services/Qoute_Api_service.dart';
import 'package:myqoutes/Services/streak_service.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  String qoute = "\nQoute of the day";
  String aurthorName = "";
  int streak = 0;

  @override
  void initState() {
    super.initState();
    loadStreak();
    loadQuote();
  }

  void loadStreak() async {
    int updatedStreak = await StreakService.updateStreak();
    setState(() => streak = updatedStreak);
  }

  void loadQuote() async {
    final data = await ApiService.getQuote();
    setState(() {
      qoute = data["quote"]!;
      aurthorName = data["author"]!;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF4C1D95), Color(0xFF0F172A)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(18),
            child: Column(
              children: [
                Expanded(
                  child: SingleChildScrollView(
                    child: Column(
                      children: [
                        Row(
                          children: [
                            Expanded(child: aiCard()),
                            const SizedBox(width: 14),
                            Expanded(child: streakCard()),
                          ],
                        ),
                        const SizedBox(height: 16),
                        quoteCard(),
                        const SizedBox(height: 16),
                        relaxCard(),
                        const SizedBox(height: 18),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Text(
                              "Meditation",
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 28,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            OutlinedButton(
                              onPressed: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) =>
                                        const MeditationListPage(),
                                  ),
                                );
                              },
                              style: OutlinedButton.styleFrom(
                                side: const BorderSide(color: Colors.white70),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(30),
                                ),
                              ),
                              child: const Text(
                                "See all",
                                style: TextStyle(color: Colors.white),
                              ),
                            )
                          ],
                        ),
                        const SizedBox(height: 12),
                        SizedBox(
                          height: 200,
                          child: ListView(
                            scrollDirection: Axis.horizontal,
                            children: [
                              meditationCard(
                                  "assets/images/sadbk.jpg", "happy"),
                              meditationCard(
                                  "assets/images/happybk.jpg", "sad"),
                              meditationCard(
                                  "assets/images/neuronsbk.jpg", "emotianal"),
                              meditationCard(
                                  "assets/images/emotionalbk.jpg", "norves"),
                            ],
                          ),
                        ),
                        const SizedBox(height: 16),
                        sleepwellCard(),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // ================= UI WIDGETS =================

  Widget aiCard() {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => const AiChatScreen()),
        );
      },
      child: Container(
        height: 150,
        decoration: cardDecoration(),
        child: const Center(
          child: Text(
            "Mr.AI",
            style: TextStyle(
              color: Colors.white,
              fontSize: 44,
              fontWeight: FontWeight.w800,
              letterSpacing: 1,
            ),
          ),
        ),
      ),
    );
  }

  Widget streakCard() {
    return Container(
      height: 150,
      decoration: cardDecoration(),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            "$streak",
            style: const TextStyle(
              color: Colors.white,
              fontSize: 46,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 4),
          const Text(
            "Day Streak",
            style: TextStyle(color: Colors.white70, fontSize: 18),
          ),
        ],
      ),
    );
  }

  Widget quoteCard() {
    return GestureDetector(
      onTap: () => loadQuote(),
      child: Container(
        height: 180,
        padding: const EdgeInsets.all(16),
        decoration: cardDecoration(),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Expanded(
              child: Center(
                child: Text(
                  qoute,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    height: 1.4,
                  ),
                ),
              ),
            ),
            Text(
              "- $aurthorName",
              style: const TextStyle(
                color: Color(0xFFB6C2FF),
                fontStyle: FontStyle.italic,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget relaxCard() {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => const RelaxScreen()),
        );
      },
      child: Container(
        height: 170,
        padding: const EdgeInsets.all(16),
        decoration: cardDecoration(),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              "Relax\nYour\nMind",
              style: TextStyle(
                color: Colors.white,
                fontSize: 32,
                fontWeight: FontWeight.bold,
                height: 1.1,
              ),
            ),
            Container(
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.08),
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.self_improvement,
                color: Colors.white,
                size: 70,
              ),
            )
          ],
        ),
      ),
    );
  }

  Widget meditationCard(String image, String moodtext) {
    return GestureDetector(
      onTap: () {},
      child: Container(
        width: 200,
        margin: const EdgeInsets.only(right: 12),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(18),
          image: DecorationImage(
            image: AssetImage(image),
            fit: BoxFit.cover,
          ),
        ),
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(18),
            gradient: LinearGradient(
              colors: [
                Colors.black.withOpacity(0.2),
                Colors.black.withOpacity(0.6),
              ],
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
            ),
          ),
          child: Align(
            alignment: Alignment.bottomLeft,
            child: Padding(
                padding: EdgeInsets.all(8),
                child: Text(
                  moodtext,
                  style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 20),
                )),
          ),
        ),
      ),
    );
  }

  Widget sleepwellCard() {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => const sleepListPage()),
        );
      },
      child: Container(
        height: 110,
        padding: const EdgeInsets.all(16),
        decoration: cardDecoration(),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Transform.rotate(
              angle: -0.7,
              child: const Icon(
                Icons.nightlight_round_sharp,
                color: Colors.white,
                size: 70,
              ),
            ),
            const Text(
              "Sleep Well",
              style: TextStyle(
                color: Colors.white,
                fontSize: 30,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }

  BoxDecoration cardDecoration() {
    return BoxDecoration(
      color: Colors.white.withOpacity(0.08),
      borderRadius: BorderRadius.circular(18),
      border: Border.all(color: Colors.white.withOpacity(0.08)),
      boxShadow: [
        BoxShadow(
          color: Colors.black.withOpacity(0.25),
          blurRadius: 12,
          offset: const Offset(0, 6),
        )
      ],
    );
  }
}
