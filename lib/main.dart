import 'package:flutter/material.dart';
import 'dart:math';

void main() {
  runApp(
    MaterialApp(
      home: Scaffold(
        backgroundColor: Colors.teal.shade500,
        appBar: AppBar(
          title: Text("Dice"),
          backgroundColor: Colors.teal.shade800,
        ),
        body: DicePage(),
      ),
    ),
  );
}

class DicePage extends StatefulWidget {
  const DicePage({super.key});
  @override
  State<DicePage> createState() => _MyWidgetState();
}

class _MyWidgetState extends State<DicePage> {
  var diceleft = 0;
  var dicerigth = 0;
  void rollDice() {
    setState(() {
      diceleft = Random().nextInt(6) + 1;
        dicerigth = Random().nextInt(6) + 1;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Row(
        children: [
          Expanded(
            child: TextButton(
              onPressed: () => {
                rollDice()
              },
              child: Image.asset('images/dice$diceleft.png'),
            ),
          ),
          Expanded(
            child: TextButton(
              onPressed: () => {
              rollDice()
              },
              child: Image.asset('images/dice$dicerigth.png'),
            ),
          ),
        ],
      ),
    );
  }
}
