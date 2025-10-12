import 'package:flutter/material.dart';

class AppTheme {
  final ThemeData _lightTheme = ThemeData(
    brightness: Brightness.light,
    scaffoldBackgroundColor: const Color(0xFFE8FDFD),
    primaryColor: const Color(0xFF00BCD4),
    colorScheme: const ColorScheme.light(
      primary: Color(0xFF00BCD4),
      secondary: Color(0xFFFF7043),
    ),
    textTheme: const TextTheme(
      bodyMedium: TextStyle(fontFamily: 'PixelifySans', color: Colors.black87),
      titleLarge: TextStyle(
        fontFamily: 'PixelifySans',
        fontWeight: FontWeight.bold,
        fontSize: 20,
        color: Colors.black,
        shadows: [
          Shadow(color: Colors.white, blurRadius: 2, offset: Offset(1, 1)),
        ],
      ),
    ),
    cardColor: const Color(0xFFB2EBF2),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: const Color(0xFFB2EBF2),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: Colors.black26),
      ),
    ),
    iconTheme: const IconThemeData(color: Colors.black87),
  );

  get lightTheme => _lightTheme;

  final ThemeData _darkTheme = ThemeData(
    brightness: Brightness.dark,
    scaffoldBackgroundColor: const Color.fromARGB(255, 21, 44, 42),

    appBarTheme: const AppBarTheme(
      backgroundColor: Color.fromARGB(255, 21, 44, 42),
      titleTextStyle: TextStyle(
        color: Colors.white,
        fontSize: 20,
        fontFamily: 'PixelifySans',
        fontWeight: FontWeight.bold,
      ),
      iconTheme: IconThemeData(color: Colors.white),
    ),

    primaryColor: const Color.fromARGB(255, 40, 239, 239),

    colorScheme: const ColorScheme.dark(
      primary: Color.fromARGB(255, 40, 239, 239),
      secondary: Color.fromARGB(255, 246, 114, 90),
      surface: Color.fromARGB(255, 32, 70, 68),
      background: Color.fromARGB(255, 21, 44, 42),
    ),

    textTheme: const TextTheme(
      bodyMedium: TextStyle(
        color: Colors.white70,
        fontFamily: 'PixelifySans',
        fontSize: 16,
      ),
      bodyLarge: TextStyle(
        color: Colors.white,
        fontFamily: 'PixelifySans',
        fontSize: 18,
      ),
      titleLarge: TextStyle(
        color: Colors.white,
        fontFamily: 'PixelifySans',
        fontWeight: FontWeight.bold,
        fontSize: 22,
        shadows: [
          Shadow(
            color: Color.fromARGB(120, 0, 255, 255),
            blurRadius: 4,
            offset: Offset(1, 1),
          ),
        ],
      ),
    ),

    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: const Color.fromARGB(255, 8, 187, 246),
        foregroundColor: Colors.black,
        elevation: 6,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
          side: const BorderSide(
            color: Color.fromARGB(255, 3, 13, 14),
            width: 3,
          ),
        ),
        textStyle: const TextStyle(fontFamily: 'PixelifySans', fontSize: 16),
      ),
    ),

    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: const Color.fromARGB(255, 32, 70, 68),
      hintStyle: const TextStyle(
        color: Colors.white60,
        fontFamily: 'PixelifySans',
      ),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(20),
        borderSide: const BorderSide(
          color: Color.fromARGB(255, 3, 13, 14),
          width: 2,
        ),
      ),
    ),

    iconTheme: const IconThemeData(color: Colors.white),

    cardColor: const Color.fromARGB(255, 40, 239, 239),
  );

  get darkTheme => _darkTheme;
}
