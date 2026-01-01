import 'package:flutter/material.dart';

class AppColors {
  // Original Palette
  // Royal Tech Palette (New Design System)
  static const Color primary = Color(0xFF0B1120); // Royal Navy (Deepest BG)
  static const Color secondary = Color(
    0xFF1E40AF,
  ); // Corporate Blue (Primary Action)
  static const Color accent = Color(
    0xFFD4AF37,
  ); // Champagne Gold (Luxury Highlights)

  static const Color background = Color(0xFFF8FAFC); // Slate 50
  static const Color surface = Color(0xFFFFFFFF);

  static const Color textPrimary = Color(0xFF0F172A); // Slate 900
  static const Color textSecondary = Color(0xFF64748B); // Slate 500

  static const Color success = Color(0xFF10B981); // Emerald
  static const Color warning = Color(0xFFF59E0B); // Amber
  static const Color danger = Color(0xFFEF4444); // Ruby

  // Jabali Brand Specifics
  static const Color jabaliRed = Color(0xFFA01E20);
  static const Color jabaliBlue = Color(
    0xFF1E40AF,
  ); // Aligned with Corporate Blue
  static const Color jabaliBlueDark = Color(0xFF1E3A8A); // Deep Blue
  static const Color jabaliGold = Color(0xFFD4AF37);
  static const Color jabaliGrey = Color(0xFF64748B); // Mapped to Slate 500

  // Dark Theme Palette
  static const Color darkBackground = Color(0xFF0B1120); // Royal Navy
  static const Color darkSurface = Color(0xFF0F172A); // Prestige Blue
  static const Color darkCard = Color(0xFF1E293B); // Slate 800

  static const Color darkTextPrimary = Color(0xFFF8FAFC); // Slate 50
  static const Color darkTextSecondary = Color(0xFF94A3B8); // Slate 400

  static const Color lightBorder = Color(0xFFE2E8F0); // Slate 200
  static const Color darkBorder = Color(0xFF1E293B); // Slate 800

  // Compatibility / Semantic Aliases (Restoring missing fields)
  static const Color lightBackground = background;
  static const Color lightSurface = surface;
  static const Color lightTextPrimary = textPrimary;
  static const Color lightTextSecondary = textSecondary;
  static const Color lightGridBackground = Color(0xFFF1F5F9); // Slate 100

  // Gradients
  static const LinearGradient primaryGradient = LinearGradient(
    colors: [Color(0xFF1E40AF), Color(0xFF1E3A8A)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient goldGradient = LinearGradient(
    colors: [Color(0xFFD4AF37), Color(0xFFF3E5AB), Color(0xFFD4AF37)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
}
