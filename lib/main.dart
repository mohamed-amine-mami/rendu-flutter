import 'package:flutter/material.dart';
import 'package:workshop_4sim2_2526/pages/signup.dart';
import 'package:workshop_4sim2_2526/pages/login.dart';
import 'package:workshop_4sim2_2526/pages/library/library.dart';
import 'package:workshop_4sim2_2526/pages/home/home.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "G-STORE ESPRIT",
      debugShowCheckedModeBanner: false,
      // Change the widget below to test another screen (LoginPage, Signup, Home, LibraryPage, etc.).
      home: const LibraryPage(),
    );
  }
}
