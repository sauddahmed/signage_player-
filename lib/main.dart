import 'package:flutter/material.dart';
import 'screens/player_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false, // cleaner UI
      title: 'Signage Player',
      theme: ThemeData.dark(), // better for media apps
      home: const PlayerScreen(),
    );
  }
}
