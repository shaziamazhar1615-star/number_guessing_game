
import 'dart:math';
import 'package:flutter/material.dart';
import '../database/database_helper.dart';

class GameScreen extends StatefulWidget {
  const GameScreen({super.key});

  @override
  State<GameScreen> createState() => _GameScreenState();
}

class _GameScreenState extends State<GameScreen> {
  int secretNumber = Random().nextInt(100) + 1;
  int attempts = 0;
  int score = 0;

  bool isWon = false;
  bool isGameOver = false;

  String message = 'Guess a number between 1 and 100';

  final controller = TextEditingController();
  final db = DatabaseHelper();

  Future<void> checkGuess() async {
    int? guess = int.tryParse(controller.text);

    if (guess == null || guess < 1 || guess > 100) {
      setState(() {
        message = 'Enter a number between 1 and 100';
      });
      return;
    }

    if (isWon || isGameOver) return;

    setState(() {
      attempts++;
    });

    if (guess == secretNumber) {
      setState(() {
        isWon = true;
        score += 10;
        message = 'Congratulations! You Won!';
      });

      try {
        await db.insertGame(secretNumber, attempts);
      } catch (e) {
        if (!mounted) return;
        setState(() {
          message = 'You Won! But history could not be saved.';
        });
      }
    } else if (attempts >= 10) {
      setState(() {
        isGameOver = true;
        message = 'Game Over! Number was $secretNumber';
      });
    } else {
      setState(() {
        message = guess < secretNumber
            ? 'Too Low! Try Higher'
            : 'Too High! Try Lower';
      });
    }

    controller.clear();
  }

  void restartGame() {
    setState(() {
      secretNumber = Random().nextInt(100) + 1;
      attempts = 0;
      score = 0;
      isWon = false;
      isGameOver = false;
      message = 'Guess a number between 1 and 100';
      controller.clear();
    });
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blue.shade50,
      appBar: AppBar(
        title: const Text('Guessing Game'),
        centerTitle: true,
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(
                Icons.emoji_events,
                size: 70,
                color: Colors.orange,
              ),

              const SizedBox(height: 15),

              Text(
                message,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 20),

              Text(
                'Score: $score',
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: Colors.green,
                ),
              ),

              Text('Attempts: $attempts / 10'),

              const SizedBox(height: 20),

              TextField(
                controller: controller,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  hintText: 'Enter your guess',
                  border: OutlineInputBorder(),
                  filled: true,
                  fillColor: Colors.white,
                ),
              ),

              const SizedBox(height: 15),

              ElevatedButton(
                onPressed: (isWon || isGameOver) ? null : checkGuess,
                child: const Text('Check Guess'),
              ),

              const SizedBox(height: 10),

              ElevatedButton.icon(
                onPressed: restartGame,
                icon: const Icon(Icons.refresh),
                label: const Text('Restart Game'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
