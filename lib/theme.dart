import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AfrisphereTheme {
  // Primary Palette
  static const Color p1 = Color(0xFF6C3FC5);
  static const Color p2 = Color(0xFF8B5CF6);
  static const Color p3 = Color(0xFFA78BFA);
  static const Color pl = Color(0xFFF5F0FF);
  static const Color pd = Color(0xFF2D1B69);

  // Accent Palette
  static const Color a1 = Color(0xFFF59E0B);
  static const Color a2 = Color(0xFFFBBF24);
  static const Color al = Color(0xFFFFFBEB);
  static const Color ad = Color(0xFF92400E);

  // Status Colors
  static const Color t1 = Color(0xFF0F766E);
  static const Color tl = Color(0xFFF0FDFA);
  static const Color r1 = Color(0xFFDC2626);
  static const Color rl = Color(0xFFFEF2F2);
  static const Color g1 = Color(0xFF16A34A);
  static const Color gl = Color(0xFFF0FDF4);

  // Text Colors
  static const Color txt1 = Color(0xFF111827);
  static const Color txt2 = Color(0xFF374151);
  static const Color txt3 = Color(0xFF6B7280);
  static const Color txt4 = Color(0xFF9CA3AF);

  // Background Colors
  static const Color bg1 = Color(0xFFFFFFFF);
  static const Color bg2 = Color(0xFFF9FAFB);
  static const Color bg3 = Color(0xFFF3F0FF);

  // Borders
  static const Color bd = Color(0xFFE5E7EB);
  static const Color bd2 = Color(0xFFD1D5DB);

  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.fromSeed(
        seedColor: p1,
        primary: p1,
        secondary: p2,
        surface: bg1,
        error: r1,
        onPrimary: Colors.white,
        onSecondary: Colors.white,
        onSurface: txt1,
      ),
      scaffoldBackgroundColor: bg2,
      fontFamily: GoogleFonts.inter().fontFamily,
      textTheme: GoogleFonts.interTextTheme().copyWith(
        displayLarge: GoogleFonts.syne(
          fontSize: 32,
          fontWeight: FontWeight.w800,
          color: p1,
        ),
        displayMedium: GoogleFonts.syne(
          fontSize: 26,
          fontWeight: FontWeight.w800,
          color: p1,
        ),
        displaySmall: GoogleFonts.syne(
          fontSize: 22,
          fontWeight: FontWeight.w700,
          color: txt1,
        ),
        titleLarge: GoogleFonts.syne(
          fontSize: 18,
          fontWeight: FontWeight.w700,
          color: txt1,
        ),
        titleMedium: GoogleFonts.inter(
          fontSize: 16,
          fontWeight: FontWeight.w600,
          color: txt1,
        ),
        bodyLarge: GoogleFonts.inter(
          fontSize: 14,
          color: txt2,
        ),
        bodyMedium: GoogleFonts.inter(
          fontSize: 13,
          color: txt3,
        ),
        labelSmall: GoogleFonts.inter(
          fontSize: 11,
          color: txt4,
          fontWeight: FontWeight.w500,
        ),
      ),
      cardTheme: CardThemeData(
        color: bg1,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
          side: const BorderSide(color: bd),
        ),
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: p1,
        foregroundColor: Colors.white,
        elevation: 0,
      ),
    );
  }
}
