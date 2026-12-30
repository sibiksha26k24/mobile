import 'package:flutter/material.dart';

/// High-contrast, sunlit-friendly color palette designed for readability.
abstract final class AppColors {
  // Primary & accents (tested for strong contrast on white and dark surfaces).
  static const Color primarySeed = Color(0xFF145C3E); // Deep paddy green
  static const Color primarySoft = Color(0xFFE3F2EB);
  static const Color secondaryAccent = Color(0xFFA85D0E); // Warm harvest amber
  static const Color secondarySoft = Color(0xFFFDF0E0);
  static const Color tertiaryAccent = Color(0xFF1F5B6B); // Canal teal
  static const Color tertiarySoft = Color(0xFFE2F0F4);

  // Clean, glare-reduced surfaces.
  static const Color lightSurface = Color(0xFFF5F7F2);
  static const Color lightCard = Color(0xFFFFFFFF);
  static const Color lightBorder = Color(0xFFD5DDD2);

  static const Color darkSurface = Color(0xFF0E1512);
  static const Color darkCard = Color(0xFF17221D);
  static const Color darkBorder = Color(0xFF2B3B33);

  // Semantic feedback colors (strong contrast).
  static const Color success = Color(0xFF166534);
  static const Color warning = Color(0xFF9A4E0B);
  static const Color danger = Color(0xFFB42318);
  static const Color info = Color(0xFF1B5668);
}
