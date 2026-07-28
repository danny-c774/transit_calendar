import 'package:flutter/material.dart';

class ThemeModel {
  // Transit Blue Theme
  static const Color _transitPrimary = Color(0xFF0066CC);
  static const Color _transitAccent = Color(0xFFFF6B35);
  
  // Subway Dark Theme
  static const Color _subwayPrimary = Color(0xFF1A1A1A);
  static const Color _subwayAccent = Color(0xFFFFD700);
  
  // Rail Elegant Theme
  static const Color _railPrimary = Color(0xFF2C3E50);
  static const Color _railAccent = Color(0xFFE74C3C);
  
  // Bus Green Theme
  static const Color _busPrimary = Color(0xFF27AE60);
  static const Color _busAccent = Color(0xFFF39C12);

  ThemeData getLightTheme(String theme) {
    switch (theme) {
      case 'subway':
        return _buildTheme(
          primary: const Color(0xFF1A1A1A),
          accent: const Color(0xFFFFD700),
          isDark: false,
        );
      case 'rail':
        return _buildTheme(
          primary: const Color(0xFF2C3E50),
          accent: const Color(0xFFE74C3C),
          isDark: false,
        );
      case 'bus':
        return _buildTheme(
          primary: const Color(0xFF27AE60),
          accent: const Color(0xFFF39C12),
          isDark: false,
        );
      default: // transit
        return _buildTheme(
          primary: _transitPrimary,
          accent: _transitAccent,
          isDark: false,
        );
    }
  }

  ThemeData getDarkTheme(String theme) {
    switch (theme) {
      case 'subway':
        return _buildTheme(
          primary: const Color(0xFF0A0A0A),
          accent: const Color(0xFFFFD700),
          isDark: true,
        );
      case 'rail':
        return _buildTheme(
          primary: const Color(0xFF1A252F),
          accent: const Color(0xFFE74C3C),
          isDark: true,
        );
      case 'bus':
        return _buildTheme(
          primary: const Color(0xFF1B5E3F),
          accent: const Color(0xFFF39C12),
          isDark: true,
        );
      default: // transit
        return _buildTheme(
          primary: const Color(0xFF003D99),
          accent: _transitAccent,
          isDark: true,
        );
    }
  }

  ThemeData _buildTheme({
    required Color primary,
    required Color accent,
    required bool isDark,
  }) {
    return ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.fromSeed(
        seedColor: primary,
        brightness: isDark ? Brightness.dark : Brightness.light,
        primary: primary,
        secondary: accent,
      ),
      fontFamily: 'Poppins',
      appBarTheme: AppBarTheme(
        backgroundColor: primary,
        foregroundColor: isDark ? Colors.white : Colors.white,
        elevation: 0,
      ),
      floatingActionButtonTheme: FloatingActionButtonThemeData(
        backgroundColor: accent,
        foregroundColor: isDark ? Colors.black : Colors.white,
      ),
      cardTheme: CardTheme(
        color: isDark ? Colors.grey[900] : Colors.white,
        elevation: 2,
      ),
      chipTheme: ChipThemeData(
        backgroundColor: isDark ? Colors.grey[800] : Colors.grey[200],
        labelStyle: TextStyle(
          color: isDark ? Colors.white : Colors.black,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }

  static const Map<String, String> themeNames = {
    'transit': '🚇 Transit Blue',
    'subway': '🌆 Subway Dark',
    'rail': '🚆 Rail Elegant',
    'bus': '🚌 Bus Green',
  };
}
