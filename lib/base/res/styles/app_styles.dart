import 'package:flutter/material.dart';

/// The design system: every colour and text style used in the app.
/// The colour idea is emerald green (calm, mosque), gold (domes) and cream.
class AppStyles {
  // ---------- Colours (0xFF means fully solid, then the hex colour) ----------
  static const Color primary = Color(0xFF0F5C4A); // emerald green
  static const Color primaryDark = Color(0xFF08382E); // darker emerald
  static const Color gold = Color(0xFFD9A441); // accent colour
  static const Color bgColor = Color(0xFFF7F5EF); // warm cream background
  static const Color textColor = Color(0xFF1F2A27);
  static const Color mutedText = Color(0xFF6B7773); // for less important text
  static const Color softGreen = Color(0xFFE3F0EB); // light highlight

  // A gradient blends two colours. Used for headers and the visitor pass.
  static const LinearGradient gradient = LinearGradient(
    colors: [primaryDark, primary],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  // ---------- Text styles ----------
  static const TextStyle title = TextStyle(
    fontSize: 26,
    fontWeight: FontWeight.w800,
    color: textColor,
  );
  static const TextStyle heading = TextStyle(
    fontSize: 19,
    fontWeight: FontWeight.w700,
    color: textColor,
  );
  static const TextStyle subheading = TextStyle(
    fontSize: 15,
    fontWeight: FontWeight.w700,
    color: textColor,
  );
  static const TextStyle body = TextStyle(
    fontSize: 14,
    height: 1.4, // line spacing
    color: textColor,
  );
  static const TextStyle caption = TextStyle(fontSize: 12.5, color: mutedText);

  /// A soft shadow that makes white cards look like they are floating.
  static const List<BoxShadow> softShadow = [
    BoxShadow(color: Color(0x14000000), blurRadius: 18, offset: Offset(0, 8)),
  ];

  /// The standard white rounded card decoration.
  static final BoxDecoration card = BoxDecoration(
    color: Colors.white,
    borderRadius: BorderRadius.circular(20),
    boxShadow: softShadow,
  );

  /// App-wide theme: buttons, text fields and app bars follow these rules.
  static final ThemeData theme = ThemeData(
    useMaterial3: true,
    colorScheme: ColorScheme.fromSeed(seedColor: primary, primary: primary),
    scaffoldBackgroundColor: bgColor,
    appBarTheme: const AppBarTheme(
      backgroundColor: bgColor,
      foregroundColor: textColor,
      elevation: 0,
    ),
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        minimumSize: const Size.fromHeight(52), // full width, easy to tap
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      ),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: Colors.white,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: BorderSide.none,
      ),
    ),
  );
}
