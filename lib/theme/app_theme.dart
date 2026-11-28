import 'package:flutter/material.dart';

abstract final class AppTheme {
  static const Color _darkGreen = Color(0xFF1E3A1E);
  static const Color _darkCard = Color(0xFF242B24);

  static final ThemeData light = ThemeData(
    colorScheme: ColorScheme.fromSeed(
      seedColor: Colors.lightGreen,
      brightness: Brightness.light,
    ),
    scaffoldBackgroundColor: const Color(0xFFF7F9F4),
    appBarTheme: const AppBarTheme(
      backgroundColor: Colors.lightGreen,
      foregroundColor: Colors.black,
      surfaceTintColor: Colors.transparent,
      elevation: 0,
    ),
    textTheme: const TextTheme(
      bodyLarge: TextStyle(color: Colors.black87),
      bodyMedium: TextStyle(fontSize: 16, color: Colors.black87),
      titleMedium: TextStyle(
        fontSize: 18,
        fontWeight: FontWeight.w600,
        color: Colors.black,
      ),
    ),
    cardTheme: const CardThemeData(color: Colors.white),
    iconTheme: const IconThemeData(color: Colors.blueGrey),
    listTileTheme: const ListTileThemeData(iconColor: Colors.blueGrey),
    navigationBarTheme: NavigationBarThemeData(
      backgroundColor: Colors.lightGreen.shade100,
      indicatorColor: Colors.lightGreen.shade300,
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.black,
        foregroundColor: Colors.white,
        shape: const StadiumBorder(),
      ),
    ),
  );

  static final ThemeData dark = ThemeData(
    colorScheme: ColorScheme.fromSeed(
      seedColor: Colors.lightGreen,
      brightness: Brightness.dark,
    ),
    scaffoldBackgroundColor: const Color(0xFF121512),
    appBarTheme: const AppBarTheme(
      backgroundColor: _darkGreen,
      foregroundColor: Colors.white,
      surfaceTintColor: Colors.transparent,
      elevation: 0,
    ),
    textTheme: const TextTheme(
      bodyLarge: TextStyle(color: Colors.white70),
      bodyMedium: TextStyle(fontSize: 16, color: Colors.white70),
      titleMedium: TextStyle(
        fontSize: 18,
        fontWeight: FontWeight.w600,
        color: Colors.white,
      ),
    ),
    cardTheme: const CardThemeData(color: _darkCard),
    iconTheme: const IconThemeData(color: Colors.lightGreenAccent),
    listTileTheme: const ListTileThemeData(
      iconColor: Colors.lightGreenAccent,
      textColor: Colors.white70,
    ),
    navigationBarTheme: const NavigationBarThemeData(
      backgroundColor: _darkGreen,
      indicatorColor: Color(0xFF3F6B3F),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.lightGreen,
        foregroundColor: Colors.black,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
    ),
  );
}
