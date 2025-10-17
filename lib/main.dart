import 'package:flutter/material.dart';
import 'package:tes_wikrama/pages/profilecard.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false, // Hilangkan banner debug
      title: 'Profile Card Demo',
      home: Scaffold(
        backgroundColor: const Color(0xFFEFF2F5),
        body: const SafeArea(
          child: Center(
            child: ProfileCard(), // Panggil widget dari file terpisah
          ),
        ),
      ),
    );
  }
}
