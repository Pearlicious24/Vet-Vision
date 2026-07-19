import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

class StatusPill extends StatelessWidget {
  final String text;
  final Color fg;
  final Color bg;

  const StatusPill({super.key, required this.text, required this.fg, required this.bg});

  factory StatusPill.demand(String level) {
    return StatusPill(text: level, fg: AppColors.primary, bg: AppColors.accentSoft);
  }

  factory StatusPill.store(bool open) {
    return StatusPill(
      text: open ? 'Open' : 'Closed',
      fg: open ? AppColors.primary : AppColors.danger,
      bg: open ? AppColors.accentSoft : const Color(0xFFF6E4E4),
    );
  }

  @override
  Widget build(BuildContext context) => Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
        decoration: BoxDecoration(color: bg, borderRadius: BorderRadius.circular(20)),
        child: Text(text, style: TextStyle(color: fg, fontWeight: FontWeight.w700, fontSize: 12)),
      );
}