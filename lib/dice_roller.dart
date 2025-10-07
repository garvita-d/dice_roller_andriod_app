import 'package:flutter/material.dart';
import 'dart:math';

class DiceRoller extends StatefulWidget {
  //not a build method

  const DiceRoller({super.key});

  @override
  State<DiceRoller> createState() {
    return _DiceRollerState();
  } // returns state object
}

class _DiceRollerState extends State<DiceRoller> {
  // _ means this state can only be used here only internally
  final randomizer = Random();
  var currentDiceRoll = 2;

  void rollDice() {
    setState(() {
      //re-executes build and updates the image

      currentDiceRoll = randomizer.nextInt(6) + 1; // value between 1-6
      //activeDiceImage =
      //'assets/images/dice-$diceRoll.png'; //injects dice roll value into string
    });
  }

  @override
  Widget build(context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Image.asset('assets/images/dice-$currentDiceRoll.png', width: 200),
        const SizedBox(height: 20), // takes up the space between img and button
        //3 diff buttons
        //ElevatedButton(onPressed: onPressed, child: child)//bg and shaow
        //OutlinedButton(onPressed: onPressed, child: child)// no bg but a border
        TextButton(
          onPressed: rollDice,
          style: TextButton.styleFrom(
            // padding: const EdgeInsets.only(top: 20),
            foregroundColor: Colors.white,
            textStyle: TextStyle(fontSize: 28),
          ),
          child: const Text('Roll Dice'),
        ), // option1 another 1 is creating a method
      ],
    );
  }
}
