import 'package:flutter/material.dart';

/// Colors sampled directly from the provided Login / Registration designs.
class AppColors {
  AppColors._();

  /// Overall page background (soft blue-gray).
  static const Color background = Color(0xFFF2F5FA);

  /// Background used behind the form panel / input fields (soft green-white).
  static const Color fieldBackground = Color(0xFFF5FAF6);

  /// Primary brand / accent color used for buttons & links.
  static const Color primary = Color(0xFF2B953D);

  /// Slightly darker shade of primary, used for pressed states & gradients.
  static const Color primaryDark = Color(0xFF1F7A2F);

  /// Deep near-black-green used for headings.
  static const Color textDark = Color(0xFF0B3312);

  /// Muted gray used for secondary / label text.
  static const Color textGray = Color(0xFF8C8C8C);

  /// Light border color for input fields & social buttons.
  static const Color border = Color(0xFFDFE6E1);

  static const Color white = Color(0xFFFFFFFF);

  /// Soft decorative accents for the illustration panel.
  static const Color accentLight = Color(0xFFCFE9D6);
  static const Color accentSoft = Color(0xFFE7F3EA);

  // ---- Dashboard-specific tones (sampled from Dashboard.png) ----
 
  /// Teal-green used for the active sidebar nav pill.
  static const Color navActive = Color(0xFF1D9E75);
 
  /// Bright success green used for stat-card accents / positive deltas.
  static const Color success = Color(0xFF30BB48);
 
  /// Red used for the "needs attention" stat card & low-stock states.
  static const Color danger = Color(0xFFBB3030);
  static const Color dangerBg = Color(0xFFF6E4E4);
 
  /// Bar-chart tones (monthly sales trend).
  static const Color chartBarLight = Color(0xFF9FE1CB);
  static const Color chartBarDark = Color(0xFF1D9E75);
 
  /// Branch-share progress bar tones.
  static const Color branchBarA = Color(0xFF2B953D);
  static const Color branchBarB = Color(0xFF4EEF68);
 
  /// Status pill tones.
  static const Color pillGreenBg = Color(0xFFC9F4D4);
  static const Color pillGreenText = Color(0xFF1D8A46);
  static const Color pillAmberBg = Color(0xFFF5EBCF);
  static const Color pillAmberText = Color(0xFFB8860B);
 
  static const Color avatarGreen = Color(0xFF30A043);
  static const Color sidebarDivider = Color(0xFFEDEFEE);

  static Color? get textMuted => null;

  static Color? get surface => null;

  static Color? get bg => null;
}