import 'package:flutter/material.dart';
import 'screens/input_screen.dart';
import 'dart:math';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_ai/firebase_ai.dart';
import 'firebase_options.dart';

void main() {
  runApp(const PetFinder());
}

class PetFinder extends StatelessWidget {
  const PetFinder({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Poster Generator',
      home: const InputScreen(title: 'Campus event organizer poster'),
    );
  }
}