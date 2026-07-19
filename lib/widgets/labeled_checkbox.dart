import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';
import 'animated_scale_button.dart';

/// A checkbox with an animated check-in, paired with either a plain
/// label or rich text (so "Terms of Service" / "Privacy Policy" can
/// be styled as green links inline), used for consent checkboxes and
/// "Remember me".
class LabeledCheckbox extends StatelessWidget {
  const LabeledCheckbox({
    super.key,
    required this.value,
    required this.onChanged,
    this.label,
    this.richLabel,
  }) : assert(label != null || richLabel != null);

  final bool value;
  final ValueChanged<bool> onChanged;
  final String? label;
  final List<InlineSpan>? richLabel;

  @override
  Widget build(BuildContext context) {
    return AnimatedScaleButton(
      scaleAmount: 0.97,
      onTap: () => onChanged(!value),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          AnimatedContainer(
            duration: const Duration(milliseconds: 160),
            curve: Curves.easeOut,
            width: 20,
            height: 20,
            margin: const EdgeInsets.only(top: 1),
            decoration: BoxDecoration(
              color: value ? AppColors.primary : AppColors.white,
              borderRadius: BorderRadius.circular(5),
              border: Border.all(
                color: value ? AppColors.primary : AppColors.border,
                width: 1.4,
              ),
            ),
            child: AnimatedScale(
              duration: const Duration(milliseconds: 160),
              scale: value ? 1 : 0,
              curve: Curves.easeOut,
              child: const Icon(Icons.check_rounded, size: 15, color: AppColors.white),
            ),
          ),
          const SizedBox(width: 10),
          Flexible(
            fit: FlexFit.loose,
            child: label != null
                ? Text(label!, style: AppTextStyles.footerText.copyWith(color: AppColors.textDark))
                : RichText(
                    text: TextSpan(
                      style: AppTextStyles.footerText.copyWith(color: AppColors.textDark),
                      children: richLabel,
                    ),
                  ),
          ),
        ],
      ),
    );
  }
}