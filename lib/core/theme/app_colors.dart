// App color constants and jersey color palette
import 'package:flutter/material.dart';

class AppColors {
  AppColors._();

  // Primary palette
  static const Color primaryGreen = Color(0xFF1B5E20);
  static const Color primaryGreenLight = Color(0xFF2E7D32);
  static const Color secondaryOrange = Color(0xFFFF6F00);
  static const Color secondaryOrangeLight = Color(0xFFFF8F00);

  // Surface colors
  static const Color surface = Color(0xFFFAFAFA);
  static const Color background = Color(0xFFF5F5F5);
  static const Color surfaceDark = Color(0xFF1E1E1E);
  static const Color backgroundDark = Color(0xFF121212);

  // Pitch colors
  static const Color pitchDark = Color(0xFF1B5E20);
  static const Color pitchLight = Color(0xFF2E7D32);
  static const Color pitchLines = Colors.white;

  // Position colors
  static const Color goalkeeper = Color(0xFFFF6F00);
  static const Color defender = Color(0xFF1565C0);
  static const Color midfielder = Color(0xFF2E7D32);
  static const Color forward = Color(0xFFC62828);

  // Rating colors
  static const Color ratingHigh = Color(0xFF2E7D32);
  static const Color ratingMid = Color(0xFFF9A825);
  static const Color ratingLow = Color(0xFFC62828);

  // 16 predefined jersey colors
  static const List<Color> jerseyColors = [
    Color(0xFFD32F2F), // Kirmizi
    Color(0xFF1565C0), // Mavi
    Color(0xFFFDD835), // Sari
    Color(0xFFFFFFFF), // Beyaz
    Color(0xFF212121), // Siyah
    Color(0xFFFF6F00), // Turuncu
    Color(0xFF2E7D32), // Yesil
    Color(0xFF7B1FA2), // Mor
    Color(0xFF0D47A1), // Lacivert
    Color(0xFF880E4F), // Bordo
    Color(0xFF00897B), // Turkuaz
    Color(0xFFE91E63), // Pembe
    Color(0xFF757575), // Gri
    Color(0xFF795548), // Kahverengi
    Color(0xFFFFB300), // Altin
    Color(0xFFBDBDBD), // Gumus
  ];

  static const List<String> jerseyColorNames = [
    'Kirmizi',
    'Mavi',
    'Sari',
    'Beyaz',
    'Siyah',
    'Turuncu',
    'Yesil',
    'Mor',
    'Lacivert',
    'Bordo',
    'Turkuaz',
    'Pembe',
    'Gri',
    'Kahverengi',
    'Altin',
    'Gumus',
  ];
}
