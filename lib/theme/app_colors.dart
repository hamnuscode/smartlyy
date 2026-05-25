import 'package:flutter/material.dart';

class AppColors {
  AppColors._();

  static const Color teal = Color(0xFF2A7A6F);
  static const Color tealDark = Color(0xFF1B5C4F);
  static const Color tealLight = Color(0xFF3D9688);
  static const Color tealBg = Color(0xFFEAF4F2);
  static const Color tealBgMid = Color(0xFFC8E6E1);

  static const Color red = Color(0xFFE63329);
  static const Color gold = Color(0xFFC9A84C);
  static const Color goldLight = Color(0xFFF0D080);

  static const Color black = Color(0xFF0B1215);
  static const Color grey1 = Color(0xFF2D3748);
  static const Color grey2 = Color(0xFF4A5568);
  static const Color grey3 = Color(0xFF718096);
  static const Color grey4 = Color(0xFFCBD5E0);
  static const Color grey5 = Color(0xFFEDF2F7);
  static const Color grey6 = Color(0xFFF7FAFC);
  static const Color white = Color(0xFFFFFFFF);

  static const Color green = Color(0xFF22C55E);
  static const Color greenBg = Color(0xFFDCFCE7);

  static const Color amber = Color(0xFFF59E0B);
  static const Color amberBg = Color(0xFFFEF3C7);

  static const Color red2 = Color(0xFFEF4444);
  static const Color redBg = Color(0xFFFEE2E2);

  // Gradient helpers
  static const LinearGradient tealGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [teal, tealDark],
    stops: [0.0, 1.0],
  );

  static const LinearGradient tealGradient160 = LinearGradient(
    begin: Alignment(-0.64, -1.0),
    end: Alignment(0.64, 1.0),
    colors: [teal, tealDark],
  );

  // Shadows
  static List<BoxShadow> get shadow => [
        BoxShadow(
          color: Colors.black.withOpacity(0.07),
          blurRadius: 8,
          offset: const Offset(0, 2),
        ),
      ];

  static List<BoxShadow> get shadowMd => [
        BoxShadow(
          color: Colors.black.withOpacity(0.09),
          blurRadius: 16,
          offset: const Offset(0, 4),
        ),
      ];

  static List<BoxShadow> get shadowLg => [
        BoxShadow(
          color: Colors.black.withOpacity(0.11),
          blurRadius: 32,
          offset: const Offset(0, 8),
        ),
      ];

  static List<BoxShadow> get shadowTeal => [
        BoxShadow(
          color: const Color(0x472A7A6F),
          blurRadius: 24,
          offset: const Offset(0, 8),
        ),
      ];
}
