import 'package:flutter/material.dart';
import 'package:lab6/widgets/sign_in_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget { //наслідує
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Auth App',
      theme: ThemeData(
        primaryColor: const Color(0xFF033d5a),
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF033d5a)),
        useMaterial3: true,
      ),
      home: const SignInScreen(), //початковий домашній екран
    );
  }
}
