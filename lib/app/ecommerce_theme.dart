import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// E-Commerce App Theme - Furniture Shop Style
class EcommerceTheme {
  // Primary Colors (from reference)
  static const Color primary = Color(0xFF4A6572); // Dark teal/slate
  static const Color primaryDark = Color(0xFF344955); // Darker header
  static const Color accent = Color(0xFFB8D4E3); // Light blue tint
  static const Color accentLight = Color(0xFFE8F4F8); // Very light blue

  // Neutrals
  static const Color background = Color(0xFFF5F5F5);
  static const Color surface = Color(0xFFFFFFFF);
  static const Color textDark = Color(0xFF232323);
  static const Color textMuted = Color(0xFF8E8E8E);

  // Product Colors (for color selector)
  static const Color colorBlue = Color(0xFF4A6572);
  static const Color colorPink = Color(0xFFE8B4B8);
  static const Color colorBeige = Color(0xFFE8DCD0);

  // Category icon background
  static const Color categoryBg = Color(0xFFD4E5ED);

  // Text Styles
  static TextStyle get headingLarge => GoogleFonts.poppins(
    fontSize: 24,
    fontWeight: FontWeight.bold,
    color: textDark,
  );

  static TextStyle get headingMedium => GoogleFonts.poppins(
    fontSize: 20,
    fontWeight: FontWeight.w600,
    color: textDark,
  );

  static TextStyle get bodyLarge => GoogleFonts.poppins(
    fontSize: 16,
    fontWeight: FontWeight.w500,
    color: textDark,
  );

  static TextStyle get bodyMedium => GoogleFonts.poppins(
    fontSize: 14,
    fontWeight: FontWeight.w400,
    color: textMuted,
  );

  static TextStyle get priceStyle => GoogleFonts.poppins(
    fontSize: 18,
    fontWeight: FontWeight.bold,
    color: textDark,
  );

  static TextStyle get priceLarge => GoogleFonts.poppins(
    fontSize: 28,
    fontWeight: FontWeight.bold,
    color: textDark,
  );

  // Border Radius
  static BorderRadius get radiusSmall => BorderRadius.circular(12);
  static BorderRadius get radiusMedium => BorderRadius.circular(16);
  static BorderRadius get radiusLarge => BorderRadius.circular(24);

  // Shadows
  static BoxShadow get cardShadow => BoxShadow(
    color: Colors.black.withValues(alpha: 0.08),
    blurRadius: 10,
    offset: const Offset(0, 4),
  );
}
