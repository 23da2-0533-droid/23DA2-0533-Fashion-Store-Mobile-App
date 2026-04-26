import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  // App Color System
  static const Color background = Color(0xFFF5F5F5);
  static const Color onBackground = Color(0xFF212121);

  // Subtle page background tints (to avoid every page looking identical)
  static const Color homeBackground = Color(0xFFFFF5EF); // warm
  static const Color exploreBackground = Color(0xFFF2FBF9); // mint
  static const Color shopBackground = Color(0xFFF4F7FF); // soft blue
  static const Color cartBackground = Color(0xFFFFF7F0); // peach
  static const Color profileBackground = Color(0xFFF7F3FF); // lavender

  static const Color primary = Color(0xFFF85606); // Dark red
  static const Color onPrimary = Color(0xFFFFFFFF);
  static const Color primaryContainer = Color(0xFFFF7A2E);
  static const Color onPrimaryContainer = Color(0xFFFFFFFF);

  static const Color secondary = Color(0xFF757575);
  static const Color onSecondary = Color(0xFFFFFFFF);

  static const Color surface = Color(0xFFFFFFFF);
  static const Color onSurface = Color(0xFF212121);

  static const Color surfaceContainerLowest = Color(0xFFFFFFFF);
  static const Color surfaceContainerLow = Color(0xFFFAFAFA);
  static const Color surfaceContainer = Color(0xFFF5F5F5);
  static const Color surfaceContainerHigh = Color(0xFFEEEEEE);
  static const Color surfaceContainerHighest = Color(0xFFE0E0E0);

  static const Color onSurfaceVariant = Color(0xFF616161);
  static const Color outline = Color(0xFF9E9E9E);
  static const Color outlineVariant = Color(0xFFE0E0E0);

  static const Color error = Color(0xFFFF7A2E);

  // App extra colors
  static const Color saleRed = Color(0xFFFF7A2E);
  static const Color freeShipGreen = Color(0xFF4CAF50);
  static const Color starYellow = Color(0xFFFFB300);
  static const Color voucherPurple = Color(0xFF7B1FA2);

  static ThemeData get themeData {
    return ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.light(
        primary: primary,
        onPrimary: onPrimary,
        primaryContainer: primaryContainer,
        onPrimaryContainer: onPrimaryContainer,
        secondary: secondary,
        onSecondary: onSecondary,
        surface: surface,
        onSurface: onSurface,
        error: error,
        onError: Colors.white,
      ),
      scaffoldBackgroundColor: background,
      appBarTheme: const AppBarTheme(
        backgroundColor: primary,
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      textTheme: TextTheme(
        displayLarge: GoogleFonts.roboto(fontWeight: FontWeight.bold, color: onBackground),
        displayMedium: GoogleFonts.roboto(fontWeight: FontWeight.bold, color: onBackground),
        displaySmall: GoogleFonts.roboto(fontWeight: FontWeight.bold, color: onBackground),
        headlineLarge: GoogleFonts.roboto(fontWeight: FontWeight.bold, color: onBackground),
        headlineMedium: GoogleFonts.roboto(fontWeight: FontWeight.bold, color: onBackground),
        headlineSmall: GoogleFonts.roboto(fontWeight: FontWeight.bold, color: onBackground),
        titleLarge: GoogleFonts.roboto(fontWeight: FontWeight.bold, color: onBackground),
        titleMedium: GoogleFonts.roboto(fontWeight: FontWeight.w600, color: onBackground),
        titleSmall: GoogleFonts.roboto(fontWeight: FontWeight.w600, color: onBackground),

        bodyLarge: GoogleFonts.roboto(color: onSurfaceVariant),
        bodyMedium: GoogleFonts.roboto(color: onSurfaceVariant),
        bodySmall: GoogleFonts.roboto(color: onSurfaceVariant),

        labelLarge: GoogleFonts.roboto(fontWeight: FontWeight.bold, color: onSurfaceVariant),
        labelMedium: GoogleFonts.roboto(fontWeight: FontWeight.bold, color: onSurfaceVariant),
        labelSmall: GoogleFonts.roboto(fontWeight: FontWeight.bold, color: onSurfaceVariant),
      ),
    );
  }

  static ThemeData get darkThemeData {
    final base = ThemeData.dark(useMaterial3: true);
    return base.copyWith(
      colorScheme: ColorScheme.fromSeed(
        seedColor: primary,
        brightness: Brightness.dark,
      ),
      scaffoldBackgroundColor: const Color(0xFF121212),
      appBarTheme: const AppBarTheme(
        backgroundColor: Color(0xFF1E1E1E),
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      cardColor: const Color(0xFF1E1E1E),
      textTheme: TextTheme(
        displayLarge: GoogleFonts.roboto(fontWeight: FontWeight.bold),
        displayMedium: GoogleFonts.roboto(fontWeight: FontWeight.bold),
        displaySmall: GoogleFonts.roboto(fontWeight: FontWeight.bold),
        headlineLarge: GoogleFonts.roboto(fontWeight: FontWeight.bold),
        headlineMedium: GoogleFonts.roboto(fontWeight: FontWeight.bold),
        headlineSmall: GoogleFonts.roboto(fontWeight: FontWeight.bold),
        titleLarge: GoogleFonts.roboto(fontWeight: FontWeight.bold),
        titleMedium: GoogleFonts.roboto(fontWeight: FontWeight.w600),
        titleSmall: GoogleFonts.roboto(fontWeight: FontWeight.w600),
        bodyLarge: GoogleFonts.roboto(),
        bodyMedium: GoogleFonts.roboto(),
        bodySmall: GoogleFonts.roboto(),
      ),
    );
  }
}
