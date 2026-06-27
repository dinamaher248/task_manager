import 'package:flutter/material.dart';

/// Application Color Constants — SOL identity
class AppColors {
  AppColors._();


/// Design tokens lifted 1:1 from the SOL web design system
/// (--void, --purple-500, --blue-glow, ...).

  static const Color voidBg = Color(0xFF06050A);
  static const Color bgDeep = Color(0xFF0B0712);
  static const Color purple900 = Color(0xFF1C0E34);
  static const Color purple700 = Color(0xFF3B1A6B);
  static const Color purple500 = Color(0xFF7A3DF0);
  static const Color blueGlow = Color(0xFF4FD8FF);
  static const Color blueDeep = Color(0xFF0EA5E9);
  static const Color neon = Color(0xFFB97BFF);
  static const Color white = Color(0xFFF8F6FC);
  static const Color danger = Color(0xFFFF6B81);

  static Color white70 = white.withOpacity(0.70);
  static Color white50 = white.withOpacity(0.50);
  static Color white30 = white.withOpacity(0.30);

  static Color glassBg = Colors.white.withOpacity(0.045);
  static Color glassBgStrong = Colors.white.withOpacity(0.07);
  static Color glassBorder = Colors.white.withOpacity(0.13);
  static Color fieldBg = Colors.white.withOpacity(0.035);
  static Color fieldBorder = Colors.white.withOpacity(0.10);

  /// Primary CTA gradient: blueGlow -> purple500
  static const LinearGradient ctaGradient = LinearGradient(
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
    colors: [blueGlow, purple500],
  );

  /// Headline text gradient: white -> lilac -> sky
  static const LinearGradient headlineGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Colors.white, Color(0xFFD8C9FF), Color(0xFF9FD9FF)],
  );

  /// Ambient backdrop used behind every screen.
  static const RadialGradient backdropTop = RadialGradient(
    center: Alignment(-0.4, -1.0),
    radius: 1.2,
    colors: [Color(0x4D7A3DF0), Colors.transparent],
  );


  // Primary Colors
  static const Color primary = Color(0xFF4FD8FF);      // blue-glow
  static const Color primaryDark = Color(0xFF0EA5E9);   // blue-deep
  static const Color primaryLight = Color(0xFF9FD9FF);


  // Secondary Colors
  static const Color secondary = Color(0xFF7A3DF0);     // purple-500
  static const Color secondaryDark = Color(0xFF3B1A6B); // purple-700
  static const Color secondaryLight = Color(0xFFB97BFF); // neon

  // Accent Colors
  static const Color accent = Color(0xFFB97BFF);         // neon
  static const Color accentDark = Color(0xFF7A3DF0);
  static const Color accentLight = Color(0xFFD8C9FF);

  // Background Colors
  static const Color background = Color(0xFF06050A);     // void
  static const Color backgroundDark = Color(0xFF06050A);  // void (نفس الداكن دايمًا)
  static const Color surface = Color(0x0FFFFFFF);         // glass-bg ~ rgba(255,255,255,0.06)
  static const Color surfaceDark = Color(0xFF0B0712);      // bg-deep

  // Text Colors
  static const Color textPrimary = Color(0xFFF8F6FC);     // white
  static const Color textSecondary = Color(0xB3F8F6FC);   // white-70
  static const Color textLight = Color(0x80F8F6FC);       // white-50
  static const Color textOnPrimary = Color(0xFF070611);   // نص غامق فوق الجراديانت

  // Status Colors
  static const Color success = Color(0xFF00B894);
  static const Color warning = Color(0xFFFFB84F);
  static const Color error = Color(0xFFFF6B81);           // danger
  static const Color info = Color(0xFF4FD8FF);

  // Border & Divider Colors
  static const Color border = Color(0x1AFFFFFF);          // glass-border rgba(255,255,255,0.13)
  static const Color divider = Color(0x14FFFFFF);

  // Gradients
  static const LinearGradient primaryGradient = LinearGradient(
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
    colors: [primary, secondary],   // blue-glow -> purple-500 (نفس زرار CTA)
  );

  static const LinearGradient accentGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [accent, secondaryLight],
  );

  static const LinearGradient darkGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [Color(0xFF1C0E34), backgroundDark],  // purple-900 -> void
  );

  static const LinearGradient successGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFF11998E), Color(0xFF38EF7D)],
  );
}
