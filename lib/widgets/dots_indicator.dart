import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

/// Small pagination-dots indicator shown under the illustration,
/// matching the design (middle dot elongated / active).
class DotsIndicator extends StatelessWidget {
  const DotsIndicator({super.key, this.count = 3, this.activeIndex = 1});

  final int count;
  final int activeIndex;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: List.generate(count, (index) {
        final bool isActive = index == activeIndex;
        return AnimatedContainer(
          duration: const Duration(milliseconds: 250),
          curve: Curves.easeOut,
          margin: const EdgeInsets.symmetric(horizontal: 4),
          width: isActive ? 22 : 8,
          height: 8,
          decoration: BoxDecoration(
            color: isActive ? AppColors.primary : AppColors.accentLight,
            borderRadius: BorderRadius.circular(8),
          ),
        );
      }),
    );
  }
}