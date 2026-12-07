import 'dart:math';

import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: MyWidget());
  }
}

class MyWidget extends StatefulWidget {
  MyWidget({super.key});

  @override
  State<MyWidget> createState() => _MyWidgetState();
}

class _MyWidgetState extends State<MyWidget> {
  final random = Random();

  int dice1 = 0;
  int dice2 = 0;
  int score = 0;
  int totalTurns = 5;

  void rollDice() {
    if (totalTurns > 0 && score < 40) {
      setState(() {
        dice1 = random.nextInt(6) + 1;
        dice2 = random.nextInt(6) + 1;

        // score += dice1 + dice2;

        if ((dice1 == 1 && dice2 == 1) || (dice1 == 6 && dice2 == 6)) {
          score += 10;
        }

        totalTurns--;
      });

      if (score >= 40) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text("Winner! 🎉")));
      }
    }
  }

  void resetGame() {
    setState(() {
      dice1 = 0;
      dice2 = 0;
      score = 0;
      totalTurns = 5;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.red,
        title: Text(
          "Dice Roll",
          style: TextStyle(
            fontSize: 30,
            fontWeight: FontWeight.w800,
            color: Colors.white,
          ),
        ),
      ),
      body: Column(
        children: [
          Expanded(
            child: Container(
              padding: EdgeInsets.all(30),
              width: double.infinity,
              color: Colors.white,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  SizedBox(height: 100),
                  Text(
                    "Score: $score",
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.w800),
                  ),
                  SizedBox(height: 20),
                  Text(
                    "Turn's Left: $totalTurns ",
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.w800),
                  ),
                ],
              ),
            ),
          ),
          Expanded(
            child: Container(
              width: double.infinity,
              padding: EdgeInsets.all(20),
              color: Colors.white,
              child: Row(
                children: [
                  SizedBox(width: 25),
                  SizedBox(
                    height: 170,
                    width: 170,
                    child: dice1 == 0
                        ? SizedBox()
                        : Image.asset("./asset/images/dice$dice1.png"),
                  ),
                  SizedBox(width: 25),
                  SizedBox(
                    height: 170,
                    width: 170,
                    child: dice2 == 0
                        ? SizedBox()
                        : Image.asset("./asset/images/dice$dice2.png"),
                  ),
                ],
              ),
            ),
          ),
          Expanded(
            child: Container(
              padding: EdgeInsets.all(20),
              width: double.infinity,
              color: Colors.white,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  GestureDetector(
                    onTap: rollDice,
                    child: Container(
                      height: 50,
                      width: 120,
                      decoration: BoxDecoration(
                        color: Colors.redAccent,
                        borderRadius: BorderRadius.circular(30),
                      ),
                      alignment: Alignment.center,
                      child: Text(
                        "Roll",
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w600,
                          fontSize: 20,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: 40),
                  GestureDetector(
                    onTap: resetGame,
                    child: Container(
                      height: 50,
                      width: 120,
                      decoration: BoxDecoration(
                        color: Colors.green,
                        borderRadius: BorderRadius.circular(30),
                      ),
                      alignment: Alignment.center,
                      child: Text(
                        "Reset",
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w600,
                          fontSize: 20,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
