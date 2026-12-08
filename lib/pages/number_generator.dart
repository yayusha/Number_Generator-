import 'dart:math';
import 'package:flutter/material.dart';

class NumberGame extends StatefulWidget {
  const NumberGame({super.key});

  @override
  State<NumberGame> createState() => _NumberGameState();
}

class _NumberGameState extends State<NumberGame> {
  final Random random = Random();

  int number1 = 0;
  int number2 = 0;

  int correct = 0;
  int incorrect = 0;
  int round = 1;

  bool gameOver = false;

  static const Color ink = Color(0xFF111111);
  static const Color softGrey = Color(0xFF8A8A8A);
  static const Color line = Color(0xFFE5E5E5);
  static const Color electricBlue = Color(0xFF0A4DFF);

  @override
  void initState() {
    super.initState();
    generateNumbers();
  }

  // Generate two different random numbers
  void generateNumbers() {
    number1 = random.nextInt(100) + 1;
    number2 = random.nextInt(100) + 1;

    while (number1 == number2) {
      number2 = random.nextInt(100) + 1;
    }
  }

  // Check selected number
  void checkAnswer(int selectedNumber) {
    if (gameOver) return;

    setState(() {
      int largerNumber = max(number1, number2);

      if (selectedNumber == largerNumber) {
        correct++;
      } else {
        incorrect++;
      }

      if (round == 10) {
        gameOver = true;
      } else {
        round++;
        generateNumbers();
      }
    });
  }

  // Restart the complete game
  void resetGame() {
    setState(() {
      correct = 0;
      incorrect = 0;
      round = 1;
      gameOver = false;
      generateNumbers();
    });
  }

  // Get final result
  String getResult() {
    if (correct > incorrect) {
      return "YOU WIN!";
    } else if (correct < incorrect) {
      return "YOU LOSE!";
    } else {
      return "IT'S A DRAW!";
    }
  }

  Color getResultColor() {
    if (correct > incorrect) {
      return const Color(0xFF2E7D32);
    } else if (correct < incorrect) {
      return const Color(0xFFC62828);
    } else {
      return softGrey;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFAFAFA),

      appBar: AppBar(
        title: const Text(
          "Number Generator",
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w500,
            letterSpacing: 0.5,
            color: ink,
          ),
        ),
        centerTitle: true,
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.white,
        elevation: 0,
        scrolledUnderElevation: 0,
        bottom: const PreferredSize(
          preferredSize: Size.fromHeight(1),
          child: Divider(height: 1, thickness: 1, color: line),
        ),
      ),

      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 400),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 32),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // Round label
                  Text(
                    gameOver ? "FINISHED" : "ROUND $round / 10",
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 12,
                      letterSpacing: 2,
                      color: softGrey,
                    ),
                  ),

                  const SizedBox(height: 12),

                  // Thin progress line
                  LinearProgressIndicator(
                    value: (gameOver ? 10 : round - 1) / 10,
                    minHeight: 2,
                    backgroundColor: line,
                    valueColor: const AlwaysStoppedAnimation<Color>(ink),
                  ),

                  const SizedBox(height: 56),

                  // Instruction or final result
                  Text(
                    gameOver ? getResult() : "Which is larger?",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 26,
                      fontWeight: gameOver ? FontWeight.w600 : FontWeight.w300,
                      color: gameOver ? getResultColor() : ink,
                    ),
                  ),

                  const SizedBox(height: 40),

                  // Number boxes
                  Row(
                    children: [
                      Expanded(child: numberBox(number1)),
                      const SizedBox(width: 16),
                      Expanded(child: numberBox(number2)),
                    ],
                  ),

                  const SizedBox(height: 40),

                  // Score
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      scoreText("Correct", correct),
                      const SizedBox(width: 36),
                      scoreText("Incorrect", incorrect),
                    ],
                  ),

                  const SizedBox(height: 36),

                  // Restart button
                  Center(
                    child: OutlinedButton(
                      onPressed: resetGame,
                      style: OutlinedButton.styleFrom(
                        foregroundColor: ink,
                        side: const BorderSide(color: ink, width: 1),
                        shape: const StadiumBorder(),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 36,
                          vertical: 14,
                        ),
                      ),
                      child: Text(
                        gameOver ? "Play again" : "Restart",
                        style: const TextStyle(fontSize: 15),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget scoreText(String label, int value) {
    return Column(
      children: [
        Text(
          "$value",
          style: const TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.w300,
            color: ink,
          ),
        ),
        const SizedBox(height: 2),
        Text(
          label,
          style: const TextStyle(fontSize: 12, color: softGrey),
        ),
      ],
    );
  }

  // Number box widget
  Widget numberBox(int number) {
    return AspectRatio(
      aspectRatio: 1,
      child: Material(
        color: gameOver ? const Color(0xFFD9D9D9) : electricBlue,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        child: InkWell(
          borderRadius: BorderRadius.circular(16),
          onTap: () => checkAnswer(number),
          child: Center(
            child: Text(
              "$number",
              style: const TextStyle(
                fontSize: 46,
                fontWeight: FontWeight.w400,
                color: Colors.white,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
