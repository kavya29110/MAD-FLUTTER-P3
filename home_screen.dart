import 'package:flutter/material.dart';
import 'match_screen.dart';

class HomeScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Match Image & Spelling")),
      body: Center(
        child: ElevatedButton(
          child: Text("Start Matching"),
          onPressed: () {
            Navigator.push(context, MaterialPageRoute(builder: (_) => MatchScreen()));
          },
        ),
      ),
    );
  }
}
