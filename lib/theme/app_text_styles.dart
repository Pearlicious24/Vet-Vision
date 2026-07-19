import 'package:flutter/material.dart';
import 'app_colors.dart';

/// Centralized text styles using the native iOS system font (SF Pro)
/// so both the landscape and mobile layouts stay visually identical in typography.
class AppTextStyles {
  AppTextStyles._();

  // On iOS/macOS, '.SF Pro Text' targets Apple's system font beautifully.
  // Falls back gracefully to standard system typography on other platforms.
  static const String fontFamily = '.SF Pro Text'; 

  static const TextStyle logo = TextStyle(
    fontFamily: fontFamily,
    fontSize: 20,
    fontWeight: FontWeight.w800,
    color: AppColors.textDark,
    letterSpacing: -0.5, // iOS typography favors slightly tighter tracking for headers
  );

  static const TextStyle heading = TextStyle(
    fontFamily: fontFamily,
    fontSize: 30,
    fontWeight: FontWeight.w800,
    color: AppColors.textDark,
    height: 1.2,
    letterSpacing: -0.5,
  );

  static const TextStyle headingMobile = TextStyle(
    fontFamily: fontFamily,
    fontSize: 24,
    fontWeight: FontWeight.w800,
    color: AppColors.textDark,
    height: 1.2,
    letterSpacing: -0.3,
  );

  static const TextStyle subtitle = TextStyle(
    fontFamily: fontFamily,
    fontSize: 14.5,
    fontWeight: FontWeight.w400,
    color: AppColors.textGray,
    letterSpacing: -0.1,
  );

  static const TextStyle fieldLabel = TextStyle(
    fontFamily: fontFamily,
    fontSize: 13.5,
    fontWeight: FontWeight.w700,
    color: AppColors.textDark,
    letterSpacing: -0.1,
  );

  static const TextStyle fieldInput = TextStyle(
    fontFamily: fontFamily,
    fontSize: 14.5,
    fontWeight: FontWeight.w400,
    color: AppColors.textDark,
  );

  static const TextStyle fieldHint = TextStyle(
    fontFamily: fontFamily,
    fontSize: 14.5,
    fontWeight: FontWeight.w400,
    color: AppColors.textGray,
  );

  static const TextStyle link = TextStyle(
    fontFamily: fontFamily,
    fontSize: 13.5,
    fontWeight: FontWeight.w700,
    color: AppColors.primary,
    letterSpacing: -0.1,
  );

  static const TextStyle buttonLabel = TextStyle(
    fontFamily: fontFamily,
    fontSize: 16,
    fontWeight: FontWeight.w700,
    color: AppColors.white,
    letterSpacing: -0.2,
  );

  static const TextStyle footerText = TextStyle(
    fontFamily: fontFamily,
    fontSize: 13.5,
    fontWeight: FontWeight.w400,
    color: AppColors.textGray,
    letterSpacing: -0.1,
  );

  static const TextStyle dividerText = TextStyle(
    fontFamily: fontFamily,
    fontSize: 12.5,
    fontWeight: FontWeight.w500,
    color: AppColors.textGray,
  );
}