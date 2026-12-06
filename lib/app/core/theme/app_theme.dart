import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  static const Color bgDark = Color(0xFF101A2D);
  static const Color cardDark = Color(0xFF1B2942);
  static const Color cardLight = Color(0xFF263752);
  static const Color primaryNeon = Color(0xFFA6E65A);
  static const Color textMuted = Color(0xFFA4B2C7);
  static const Color outline = Color(0xFF344762);

  static TextStyle get pixelFont => GoogleFonts.pressStart2p();
  static TextStyle get regularFont => GoogleFonts.poppins();

  static ThemeData get darkTheme {
    return ThemeData(
      brightness: Brightness.dark,
      scaffoldBackgroundColor: bgDark,
      primaryColor: primaryNeon,
      useMaterial3: true,
      colorScheme: const ColorScheme.dark(
        primary: primaryNeon,
        surface: cardDark,
        onPrimary: bgDark,
      ),
      textTheme: GoogleFonts.poppinsTextTheme(ThemeData.dark().textTheme)
          .copyWith(
            titleLarge: regularFont.copyWith(
              color: Colors.white,
              fontWeight: FontWeight.bold,
              fontSize: 20,
            ),
            bodyLarge: regularFont.copyWith(color: Colors.white, fontSize: 14),
            bodyMedium: regularFont.copyWith(color: textMuted, fontSize: 12),
          ),
      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.transparent,
        elevation: 0,
        iconTheme: IconThemeData(color: Colors.white),
        titleTextStyle: TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.bold,
          color: Colors.white,
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: primaryNeon,
          foregroundColor: bgDark,
          textStyle: regularFont.copyWith(
            fontWeight: FontWeight.bold,
            fontSize: 14,
          ),
          padding: const EdgeInsets.symmetric(vertical: 16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
            side: const BorderSide(color: Color(0xFFD4F7A1), width: 1.5),
          ),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: cardDark,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 16,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: outline),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: outline),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: primaryNeon, width: 1.5),
        ),
        labelStyle: regularFont.copyWith(color: textMuted),
        hintStyle: regularFont.copyWith(color: textMuted),
        prefixIconColor: textMuted,
      ),
      snackBarTheme: SnackBarThemeData(
        backgroundColor: cardLight,
        contentTextStyle: regularFont.copyWith(color: Colors.white),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }
}
