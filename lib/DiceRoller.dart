import 'package:flutter/material.dart';
import 'dart:math';

class Diceroller extends StatefulWidget {
  const Diceroller({super.key});

  @override
  State<Diceroller> createState() => _DicerollerState();
}

class _DicerollerState extends State<Diceroller> {
  int diceNum1 = 1;
  int diceNum2 = 1;
  int score = 0;
  int testScore= 0;

  void rollDice() {
    setState(() {
      Random random = Random();
      diceNum1 = random.nextInt(6) + 1;
      diceNum2 = random.nextInt(6) + 1;

      if (diceNum1 == 1 && diceNum2 == 1 || diceNum1 == 6 && diceNum2 == 6) {
        score = 10;
        testScore = 10;
      }else if(diceNum1 != 1 && diceNum2 != 1 || diceNum1 != 6 && diceNum2 != 6) {
        score = diceNum1+diceNum2;
        testScore = diceNum1+diceNum2;

      } 
      
      else {
        score = 0;
        testScore = 0;
      }
    });
  }

  void reset() {
    setState(() {
      diceNum1 = 1;
      diceNum2 = 1;
      score = 0;
      testScore = 0;
    });
  }
  
  @override
  Widget build(BuildContext context) {
      print ("SCREEN WIDTH ${MediaQuery.of(context).size.width}");
      print ("SCREEN WIDTH ${MediaQuery.of(context).size.width}");
    return Scaffold(
      appBar: AppBar(
        title: Text("Dice Roller"),
        backgroundColor: const Color.fromARGB(255, 165, 62, 62),
        foregroundColor: Colors.white,
        centerTitle: true,
      ),
      body: Container(
        padding: EdgeInsets.all(30),

        child: Column(
          children: [
            Align(
              alignment: .topRight,
              child: Text(
                "Score : $score",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
            ),

            Align(
              alignment: .topRight,
              child: Text(
                "Test Score : $testScore",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
            ),
            // SizedBox(height: 50),
            Spacer(),
            Row(
              children: [
                Expanded(
                  child: Image.asset(
                    "asset/images/dice$diceNum1.png",
                    height: 150,
                    width: 150,
                  ),
                ),
                Padding(padding: EdgeInsets.all(10)),
                Expanded(
                  child: Image.asset(
                    "asset/images/dice$diceNum2.png",
                    height: 150,
                    width: 150,
                  ),
                ),
              ],
            ),
            // SizedBox(height: 50),
            Spacer(),
            ElevatedButton(
              onPressed: () {
                rollDice();
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Color.fromARGB(255, 165, 62, 62),
                foregroundColor: Colors.white,
                elevation: 5,
              ),
              child: Text("Roll"),
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                reset();
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Color.fromARGB(255, 165, 62, 62),
                foregroundColor: Colors.white,
                elevation: 5,
              ),
              child: Text("Reset"),
            ),
          ],
        ),
      ),
    );
  }
}
