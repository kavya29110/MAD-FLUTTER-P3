import 'package:flutter/material.dart';
import 'screens/home_screen.dart';

void main() {
  runApp(ImageSpellMatchApp());
}

class ImageSpellMatchApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Image Spell Match App',
      theme: ThemeData(primarySwatch: Colors.teal),
      home: HomeScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}
