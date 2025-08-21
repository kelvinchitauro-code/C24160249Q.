import 'package:flutter/material.dart';
import 'demo_q.dart'; // Import your screen

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Demo Burger App',
      theme: ThemeData(primarySwatch: Colors.red),
      home: const IPhoneSE1(), // Start with your custom screen
    );
  }
}
