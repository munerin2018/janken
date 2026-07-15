// =============================================================
// main.dart
// アプリの入口です。テーマ（色）を決めて、じゃんけん画面を表示します。
// =============================================================

import 'package:flutter/material.dart';

import 'app/janken_screen.dart';

void main() {
  runApp(const JankenApp());
}

class JankenApp extends StatelessWidget {
  const JankenApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'じゃんけん',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal),
      ),
      home: const JankenScreen(),
    );
  }
}
