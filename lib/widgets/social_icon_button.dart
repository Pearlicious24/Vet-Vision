import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import 'animated_scale_button.dart';

enum SocialProvider { google, facebook, linkedin }

/// Circular white social-login button with a stylized brand mark,
/// wrapped in the shared press-scale animation.
class SocialIconButton extends StatelessWidget {
  const SocialIconButton({
    super.key,
    required this.provider,
    required this.onTap,
  });

  final SocialProvider provider;
  final VoidCallback onTap;

  Color get _accentColor {
    switch (provider) {
      case SocialProvider.google:
        return const Color(0xFFEA4335);
      case SocialProvider.facebook:
        return const Color(0xFF1877F2);
      case SocialProvider.linkedin:
        return const Color(0xFF0A66C2);
    }
  }

  String get _label {
    switch (provider) {
      case SocialProvider.google:
        return 'G';
      case SocialProvider.facebook:
        return 'f';
      case SocialProvider.linkedin:
        return 'in';
    }
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedScaleButton(
      onTap: onTap,
      child: Container(
        width: 56,
        height: 56,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: AppColors.white,
          shape: BoxShape.circle,
          border: Border.all(color: AppColors.border, width: 1),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.04),
              blurRadius: 6,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Text(
          _label,
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w800,
            color: _accentColor,
          ),
        ),
      ),
    );
  }
}