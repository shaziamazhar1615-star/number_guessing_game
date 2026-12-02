
import 'package:flutter/material.dart';
import 'game_screen.dart';
import 'history_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Color(0xFFE6DDFF),
              Color(0xFFD6EEFF),
              Color(0xFFFCE1F2),
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),

        child: Stack(
          children: [

            // Gaming Controllers
            Positioned(top: 100, left: 20,
              child: Icon(Icons.sports_esports, size: 55, color: Colors.purple.withOpacity(0.3))),
            Positioned(top: 170, right: 25,
              child: Icon(Icons.sports_esports, size: 60, color: Colors.blue.withOpacity(0.3))),
            Positioned(bottom: 100, left: 25,
              child: Icon(Icons.sports_esports, size: 55, color: Colors.pink.withOpacity(0.3))),
            Positioned(bottom: 160, right: 25,
              child: Icon(Icons.sports_esports, size: 60, color: Colors.purple.withOpacity(0.3))),
            Positioned(top: 350, left: 15,
              child: Icon(Icons.sports_esports, size: 40, color: Colors.blue.withOpacity(0.3))),
            Positioned(top: 400, right: 15,
              child: Icon(Icons.sports_esports, size: 40, color: Colors.pink.withOpacity(0.3))),

            // Stars
            Positioned(top: 80, right: 130,
              child: Icon(Icons.star, size: 30, color: Colors.orange.withOpacity(0.5))),
            Positioned(top: 280, left: 30,
              child: Icon(Icons.star, size: 35, color: Colors.orange.withOpacity(0.5))),
            Positioned(top: 320, right: 40,
              child: Icon(Icons.star, size: 30, color: Colors.purple.withOpacity(0.5))),
            Positioned(bottom: 70, left: 150,
              child: Icon(Icons.star, size: 35, color: Colors.orange.withOpacity(0.5))),
            Positioned(bottom: 250, right: 100,
              child: Icon(Icons.star, size: 25, color: Colors.blue.withOpacity(0.5))),
            Positioned(top: 450, left: 100,
              child: Icon(Icons.star, size: 25, color: Colors.pink.withOpacity(0.5))),

            // Question Marks
            Positioned(top: 220, left: 100,
              child: Text('?', style: TextStyle(fontSize: 50, color: Colors.pink.withOpacity(0.4)))),
            Positioned(bottom: 200, right: 50,
              child: Text('?', style: TextStyle(fontSize: 55, color: Colors.purple.withOpacity(0.4)))),
            Positioned(top: 120, right: 100,
              child: Text('?', style: TextStyle(fontSize: 40, color: Colors.blue.withOpacity(0.4)))),

            // Numbers
            Positioned(bottom: 100, right: 150,
              child: Text('7', style: TextStyle(fontSize: 50, fontWeight: FontWeight.bold, color: Colors.purple.withOpacity(0.3)))),
            Positioned(top: 350, left: 100,
              child: Text('3', style: TextStyle(fontSize: 45, fontWeight: FontWeight.bold, color: Colors.blue.withOpacity(0.3)))),
            Positioned(bottom: 280, left: 30,
              child: Text('9', style: TextStyle(fontSize: 45, fontWeight: FontWeight.bold, color: Colors.pink.withOpacity(0.3)))),

            // Main Screen
            SafeArea(
              child: Column(
                children: [

                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(20),
                    decoration: const BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          Color(0xFF7B2FF7),
                          Color(0xFF2196F3),
                        ],
                      ),
                    ),
                    child: const Text(
                      '🎮 Number Guessing Game',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ),

                  Expanded(
                    child: Center(
                      child: SingleChildScrollView(
                        padding: const EdgeInsets.all(20),
                        child: Container(
                          width: 430,
                          padding: const EdgeInsets.all(30),
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.95),
                            borderRadius: BorderRadius.circular(30),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.deepPurple.withOpacity(0.15),
                                blurRadius: 25,
                                offset: const Offset(0, 10),
                              ),
                            ],
                          ),

                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [

                              const Icon(
                                Icons.emoji_events,
                                size: 100,
                                color: Colors.orange,
                              ),

                              const SizedBox(height: 20),

                              const Text(
                                'Welcome Player!',
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  fontSize: 30,
                                  fontWeight: FontWeight.bold,
                                  color: Color(0xFF302060),
                                ),
                              ),

                              const SizedBox(height: 12),

                              const Text(
                                'Guess the correct number and win!',
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  fontSize: 16,
                                  color: Colors.black54,
                                ),
                              ),

                              const SizedBox(height: 35),

                              SizedBox(
                                width: double.infinity,
                                height: 55,
                                child: ElevatedButton.icon(
                                  icon: const Icon(Icons.play_arrow),
                                  label: const Text('Start Game'),
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: const Color(0xFF7B2FF7),
                                    foregroundColor: Colors.white,
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(30),
                                    ),
                                  ),
                                  onPressed: () {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) => const GameScreen(),
                                      ),
                                    );
                                  },
                                ),
                              ),

                              const SizedBox(height: 18),

                              SizedBox(
                                width: double.infinity,
                                height: 55,
                                child: ElevatedButton.icon(
                                  icon: const Icon(Icons.history),
                                  label: const Text('Game History'),
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: const Color(0xFF2196F3),
                                    foregroundColor: Colors.white,
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(30),
                                    ),
                                  ),
                                  onPressed: () {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) => const HistoryScreen(),
                                      ),
                                    );
                                  },
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
