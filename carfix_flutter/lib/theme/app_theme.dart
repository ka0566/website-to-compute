import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppColors {
  static const Color brand = Color(0xFFFF6A2A); // orange accent
  static const Color darkBg = Color(0xFF0E1A2A);
  static const Color darkSurface = Color(0xFF151F33);
}

class AppTheme {
  static ThemeData get light {
    final base = ThemeData.from(
      colorScheme: ColorScheme.fromSeed(seedColor: AppColors.brand, brightness: Brightness.light),
      useMaterial3: true,
    );
    return base.copyWith(
      textTheme: GoogleFonts.cairoTextTheme(base.textTheme),
      appBarTheme: base.appBarTheme.copyWith(centerTitle: true),
      chipTheme: base.chipTheme.copyWith(padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2)),
    );
  }

  static ThemeData get dark {
    final base = ThemeData.from(
      colorScheme: ColorScheme.fromSeed(
        seedColor: AppColors.brand,
        brightness: Brightness.dark,
      ),
      useMaterial3: true,
    );
    return base.copyWith(
      scaffoldBackgroundColor: AppColors.darkBg,
      cardColor: AppColors.darkSurface,
      textTheme: GoogleFonts.cairoTextTheme(base.textTheme),
      appBarTheme: base.appBarTheme.copyWith(
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
      ),
      navigationBarTheme: base.navigationBarTheme.copyWith(
        indicatorColor: AppColors.brand.withOpacity(0.18),
      ),
    );
  }
}
