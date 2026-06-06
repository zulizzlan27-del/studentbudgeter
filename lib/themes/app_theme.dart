// TODO Implement this library.
import 'package:flutter/material.dart';

class AppTheme {
  static ThemeData get darkTheme {
    return ThemeData(
      brightness: Brightness.dark,
      primaryColor: const Color(0xFF6200EE), // Ungu utama
      scaffoldBackgroundColor: const Color(0xFF0F081D), // Latar belakang gelap/ungu tua
      cardColor: const Color(0xFF1F1536), // Warna kad transaksi
      colorScheme: const ColorScheme.dark(
        primary: Color(0xFF8A2BE2),
        secondary: Color(0xFF00FFFF), // Biru neon untuk highlight/garisan flow
      ),
      textTheme: const TextTheme(
        bodyLarge: TextStyle(color: Colors.white),
        bodyMedium: TextStyle(color: Colors.white70),
      ),
    );
  }
}