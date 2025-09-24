import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:my_portfolio/widgets/responsive_layout.dart';

class AppTheme {
  static ThemeData getTheme(BuildContext context) {
    bool isMobile = ResponsiveLayout.isMobile(context);

    return ThemeData(
      brightness: Brightness.dark,
      primaryColor:
          const Color(0xFF64FFDA), // A vibrant teal for primary actions
      colorScheme: const ColorScheme.dark(
        primary: Color(0xFF64FFDA), // Vibrant teal
        onPrimary: Color(0xFF001F3F), // Dark blue for text on primary
        secondary: Color(0xFF00A8E8), // Bright blue for secondary elements
        onSecondary: Colors.white,
        surface: Color(0xFF1A202C), // Dark grey for card/surface backgrounds
        onSurface: Colors.white,
        error: Colors.redAccent,
        onError: Colors.white,
      ),
      textTheme: GoogleFonts.montserratTextTheme(
        TextTheme(
          displayLarge: TextStyle(
              fontSize: isMobile ? 48.0 : 72.0,
              fontWeight: FontWeight.bold,
              color: Colors.white),
          headlineLarge: TextStyle(
              fontSize: isMobile ? 36.0 : 48.0,
              fontWeight: FontWeight.bold,
              color: Colors.white),
          headlineMedium: TextStyle(
              fontSize: isMobile ? 28.0 : 36.0,
              fontWeight: FontWeight.bold,
              color: Colors.white),
          headlineSmall: TextStyle(
              fontSize: isMobile ? 20.0 : 24.0,
              fontWeight: FontWeight.bold,
              color: Colors.white),
          titleLarge: TextStyle(
              fontSize: isMobile ? 18.0 : 20.0,
              fontWeight: FontWeight.bold,
              color: Colors.white),
          titleMedium: TextStyle(
              fontSize: isMobile ? 16.0 : 18.0,
              fontWeight: FontWeight.bold,
              color: Colors.white),
          bodyLarge: TextStyle(
              fontSize: isMobile ? 14.0 : 16.0, color: Colors.white70),
          bodyMedium: TextStyle(
              fontSize: isMobile ? 12.0 : 14.0, color: Colors.white70),
          labelLarge: TextStyle(
              fontSize: isMobile ? 12.0 : 14.0,
              fontWeight: FontWeight.bold,
              color: Colors.white),
        ),
      ),
      cardTheme: CardTheme(
        elevation: 8,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(15),
        ),
        color: const Color(0xFF1A202C), // Dark grey for card backgrounds
        margin: const EdgeInsets.symmetric(vertical: 15, horizontal: 25),
      ),
      chipTheme: ChipThemeData(
        backgroundColor: const Color(0xFF64FFDA).withOpacity(0.2),
        labelStyle: const TextStyle(color: Color(0xFF64FFDA)),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(25)),
        padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
      ),
      dividerTheme: const DividerThemeData(
        color: Color(0xFF64FFDA),
        thickness: 2,
        indent: 0,
        endIndent: 0,
      ),
      shadowColor: Colors.black.withOpacity(0.5), // Custom shadow color
    );
  }
}
