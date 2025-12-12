import 'package:flutter/material.dart';

class AppConstants {
  // App Info
  static const String appName = 'LiveFeed';
  static const String appVersion = '1.0.0';
  
  // API Configuration
  static const String apiBaseUrl = 'https://api.livefeed.com/v1';
  static const Duration apiTimeout = Duration(seconds: 30);
  
  // Animation durations
  static const Duration animationDuration = Duration(milliseconds: 300);
  static const Duration splashDuration = Duration(seconds: 2);
  
  // Padding and margins
  static const double defaultPadding = 16.0;
  static const double smallPadding = 8.0;
  static const double largePadding = 24.0;
  
  // Border radius
  static const double borderRadius = 12.0;
  static const double smallBorderRadius = 8.0;
  static const double largeBorderRadius = 16.0;
  
  // Card elevation
  static const double cardElevation = 2.0;
  static const double largeCardElevation = 4.0;
  
  // Sports data
  static const List<Map<String, dynamic>> sports = [
    {
      'id': 'football',
      'name': 'Football',
      'icon': Icons.sports_soccer,
      'color': Color(0xFF10B981),
    },
    {
      'id': 'basketball',
      'name': 'Basketball',
      'icon': Icons.sports_basketball,
      'color': Color(0xFFF59E0B),
    },
    {
      'id': 'tennis',
      'name': 'Tennis',
      'icon': Icons.sports_tennis,
      'color': Color(0xFFEF4444),
    },
    {
      'id': 'american-football',
      'name': 'American Football',
      'icon': Icons.sports_football,
      'color': Color(0xFF8B5CF6),
    },
    {
      'id': 'baseball',
      'name': 'Baseball',
      'icon': Icons.sports_baseball,
      'color': Color(0xFFF97316),
    },
    {
      'id': 'ice-hockey',
      'name': 'Ice Hockey',
      'icon': Icons.sports_hockey,
      'color': Color(0xFF06B6D4),
    },
    {
      'id': 'cricket',
      'name': 'Cricket',
      'icon': Icons.sports_cricket,
      'color': Color(0xFF84CC16),
    },
    {
      'id': 'mma',
      'name': 'MMA / UFC',
      'icon': Icons.sports_mma,
      'color': Color(0xFFDC2626),
    },
    {
      'id': 'boxing',
      'name': 'Boxing',
      'icon': Icons.sports_mma,
      'color': Color(0xFF7C2D12),
    },
    {
      'id': 'rugby',
      'name': 'Rugby',
      'icon': Icons.sports_rugby,
      'color': Color(0xFF065F46),
    },
    {
      'id': 'handball',
      'name': 'Handball',
      'icon': Icons.sports_handball,
      'color': Color(0xFF1D4ED8),
    },
    {
      'id': 'volleyball',
      'name': 'Volleyball',
      'icon': Icons.sports_volleyball,
      'color': Color(0xFFBE185D),
    },
    {
      'id': 'table-tennis',
      'name': 'Table Tennis',
      'icon': Icons.sports_tennis,
      'color': Color(0xFF0E7490),
    },
    {
      'id': 'esports',
      'name': 'Esports',
      'icon': Icons.videogame_asset,
      'color': Color(0xFF7C3AED),
    },
    {
      'id': 'futsal',
      'name': 'Futsal',
      'icon': Icons.sports_soccer,
      'color': Color(0xFF15803D),
    },
    {
      'id': 'snooker',
      'name': 'Snooker',
      'icon': Icons.pool,
      'color': Color(0xFF92400E),
    },
    {
      'id': 'motorsport',
      'name': 'Motorsport',
      'icon': Icons.directions_car,
      'color': Color(0xFF1F2937),
    },
    {
      'id': 'badminton',
      'name': 'Badminton',
      'icon': Icons.sports_tennis,
      'color': Color(0xFF0F766E),
    },
    {
      'id': 'darts',
      'name': 'Darts',
      'icon': Icons.circle,
      'color': Color(0xFF881337),
    },
    {
      'id': 'aussie-rules',
      'name': 'Aussie Rules',
      'icon': Icons.sports,
      'color': Color(0xFF7C2D12),
    },
  ];
  
  // Bonus code
  static const String bonusCode = '1x200p';
  static const String bonusUrl = 'https://1xpartner.com/ru/registration/');
  
  // Privacy policy
  static const String privacyPolicy = '''
LiveFeed does not collect personal data. The app displays sports data from external APIs only. No sensitive information is stored. External affiliate links are included in the Bonus section. Users must be 18+ to access betting promotions.
  ''';
}