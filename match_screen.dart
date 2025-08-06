import 'package:flutter/material.dart';
import 'dart:math';

class MatchScreen extends StatefulWidget {
  @override
  _MatchScreenState createState() => _MatchScreenState();
}

class _MatchScreenState extends State<MatchScreen> {
  final List<Map<String, String>> items = [
    {"image": "apple.png", "word": "APPLE"},
    {"image": "ball.png", "word": "BALL"},
    {"image": "cat.png", "word": "CAT"},
    {"image": "dog.png", "word": "DOG"},
  ];

  late Map<String, String> currentItem;
  String result = "";

  @override
  void initState() {
    super.initState();
    loadNewItem();
  }

  void loadNewItem() {
    final random = Random();
    setState(() {
      currentItem = items[random.nextInt(items.length)];
      result = "";
    });
  }

  void checkAnswer(String input) {
    if (input.toUpperCase().trim() == currentItem['word']) {
      setState(() {
        result = "Correct!";
      });
    } else {
      setState(() {
        result = "Try Again!";
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Match the Word")),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset("assets/images/${currentItem['image']}", height: 150),
            TextField(
              onSubmitted: checkAnswer,
              decoration: InputDecoration(labelText: "Enter the word"),
            ),
            SizedBox(height: 20),
            Text(result, style: TextStyle(fontSize: 24, color: Colors.green)),
            SizedBox(height: 20),
            ElevatedButton(
              child: Text("Next"),
              onPressed: loadNewItem,
            ),
          ],
        ),
      ),
    );
  }
}
