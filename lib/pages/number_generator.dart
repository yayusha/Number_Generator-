
import 'dart:math';
import 'package:flutter/material.dart';

class NumberGame extends StatefulWidget {
  const NumberGame({super.key});

  @override
  State<NumberGame> createState() => _NumberGameState();
}

class _NumberGameState extends State<NumberGame> {
  final Random random = Random();

  int number1 = 0;git brancg
  int number2 = 0;

  int correct = 0;
  int incorrect = 0;
  int round = 1;

  bool gameOver = false;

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
      return Colors.green;
    } else if (correct < incorrect) {
      return Colors.red;
    } else {
      return Colors.orange;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],

      appBar: AppBar(
        title: const Text(
          "Number Generator",
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        centerTitle: true,
        backgroundColor: Colors.deepPurple,
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),

        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            // Round information
            Text(
              gameOver ? "Game Completed" : "Round $round / 10",
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 30),

            // Score section
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Column(
                  children: [
                    const Text(
                      "Correct",
                      style: TextStyle(fontSize: 18),
                    ),
                    Text(
                      "$correct",
                      style: const TextStyle(
                        fontSize: 28,
                        color: Colors.green,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),

                Column(
                  children: [
                    const Text(
                      "Incorrect",
                      style: TextStyle(fontSize: 18),
                    ),
                    Text(
                      "$incorrect",
                      style: const TextStyle(
                        fontSize: 28,
                        color: Colors.red,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ],
            ),

            const SizedBox(height: 40),

            // Instruction
            Text(
              gameOver
                  ? "Here is your final result"
                  : "Select the larger number",
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w500,
              ),
            ),

            const SizedBox(height: 25),

            // Number boxes
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                numberBox(number1),
                numberBox(number2),
              ],
            ),

            const SizedBox(height: 35),

            // Final result
            if (gameOver) ...[
              Text(
                getResult(),
                style: TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                  color: getResultColor(),
                ),
              ),

              const SizedBox(height: 20),
            ],

            // Restart button
            ElevatedButton(
              onPressed: resetGame,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.deepPurple,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(
                  horizontal: 40,
                  vertical: 15,
                ),
              ),
              child: Text(
                gameOver ? "Play Again" : "Restart",
                style: const TextStyle(fontSize: 18),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Number box widget
  Widget numberBox(int number) {
    return GestureDetector(
      onTap: () => checkAnswer(number),

      child: Container(
        height: 130,
        width: 130,
        alignment: Alignment.center,

        decoration: BoxDecoration(
          color: gameOver ? Colors.grey : Colors.deepPurple,
          borderRadius: BorderRadius.circular(20),
        ),

        child: Text(
          "$number",
          style: const TextStyle(
            fontSize: 40,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
      ),
    );
  }
}
