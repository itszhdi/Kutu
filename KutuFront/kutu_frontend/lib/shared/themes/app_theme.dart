import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:kutu_frontend/shared/themes/app_pallete.dart';

class AppTheme {
  // --- СВЕТЛАЯ ТЕМА ---
  static final lightThemeMode = ThemeData.light().copyWith(
    scaffoldBackgroundColor: AppPalette.lightBackColor,
    colorScheme: const ColorScheme.light(
      primary: AppPalette.accentColor,
      secondary: AppPalette.secondAccentColor,
      tertiary: AppPalette.thirdAccentColor,
      surface: AppPalette.lightBackColor,
      onSurface: AppPalette.lightMainColor,
      outline: AppPalette.lightSecondary,
      error: AppPalette.dangerColor,
    ),
    progressIndicatorTheme: const ProgressIndicatorThemeData(
      color: AppPalette.lightMainColor,
    ),
    textTheme: _buildTextTheme(AppPalette.lightMainColor),
  );

  // --- ТЕМНАЯ ТЕМА ---
  static final darkThemeMode = ThemeData.dark().copyWith(
    scaffoldBackgroundColor: AppPalette.darkBackColor,
    colorScheme: const ColorScheme.dark(
      primary: AppPalette.secondAccentColor,
      secondary: AppPalette.dangerColor,
      surface: AppPalette.darkBackColor,
      onSurface: AppPalette.darkMainColor,
      outline: AppPalette.darkSecondary,
      error: AppPalette.dangerColor,
    ),
    progressIndicatorTheme: const ProgressIndicatorThemeData(
      color: AppPalette.darkMainColor,
    ),
    textTheme: _buildTextTheme(AppPalette.darkMainColor),
  );

  static TextTheme _buildTextTheme(Color mainTextColor) {
    return GoogleFonts.jostTextTheme().copyWith(
      displayMedium: GoogleFonts.jost(
        fontSize: 24,
        fontWeight: FontWeight.bold,
        color: mainTextColor,
      ),
      labelLarge: GoogleFonts.jost(fontSize: 18, fontWeight: FontWeight.w500),
      bodyMedium: GoogleFonts.jost(
        fontSize: 16,
        fontWeight: FontWeight.w400,
        color: mainTextColor,
      ),
      bodyLarge: GoogleFonts.jost(
        fontSize: 20,
        fontWeight: FontWeight.w400,
        color: mainTextColor,
      ),
      bodySmall: GoogleFonts.jost(
        fontSize: 12,
        fontWeight: FontWeight.w400,
        color: mainTextColor,
      ),
    );
  }
}
