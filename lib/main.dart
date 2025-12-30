import 'package:flutter/material.dart';
import 'pages/landing_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'AI Motivasi',
      theme: ThemeData(
        primarySwatch: Colors.deepPurple,
      ),
      home: const LandingPage(),
    );
  }
}
