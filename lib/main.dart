import 'package:flutter/material.dart';
import 'package:lab6/widgets/sign_in_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Auth App',

      theme: ThemeData(
        useMaterial3: true,

        // Основний колір теми
        primaryColor: const Color(0xFF033d5a),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF033d5a),
        ),

        // 🎨 Стиль для заголовків і текстів
        textTheme: const TextTheme(
          headlineMedium: TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.bold,
            color: Color(0xFF033d5a),
          ),
        ),

        // 🟦 Стиль TextField
        inputDecorationTheme: const InputDecorationTheme(
          border: OutlineInputBorder(),
          labelStyle: TextStyle(
            color: Colors.black87,
          ),
        ),

        // 🟩 Стиль ElevatedButton
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: Color(0xFF033d5a),
            foregroundColor: Colors.white,
            padding: EdgeInsets.symmetric(horizontal: 24, vertical: 14),
            textStyle: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
        ),

        // 🟥 Стиль OutlinedButton
        outlinedButtonTheme: OutlinedButtonThemeData(
          style: OutlinedButton.styleFrom(
            side: BorderSide(color: Color(0xFF033d5a), width: 1.4),
            foregroundColor: Color(0xFF033d5a),
            padding: EdgeInsets.symmetric(horizontal: 24, vertical: 14),
          ),
        ),

        // 🟨 Стиль TextButton
        textButtonTheme: TextButtonThemeData(
          style: TextButton.styleFrom(
            foregroundColor: Color(0xFF033d5a),
            textStyle: TextStyle(fontSize: 15),
          ),
        ),
      ),

      home: const SignInScreen(),
    );
  }
}
