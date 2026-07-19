import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';

/// A labeled dropdown matching the same visual style as [CustomTextField],
/// used for fields like Gender.
class CustomDropdownField extends StatefulWidget {
  const CustomDropdownField({
    super.key,
    required this.label,
    required this.hint,
    required this.items,
    required this.value,
    required this.onChanged,
    this.required = true,
    this.validator,
  });

  final String label;
  final String hint;
  final List<String> items;
  final String? value;
  final ValueChanged<String?> onChanged;
  final bool required;
  final String? Function(String?)? validator;

  @override
  State<CustomDropdownField> createState() => _CustomDropdownFieldState();
}

class _CustomDropdownFieldState extends State<CustomDropdownField> {
  bool _isFocused = false;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text(widget.label, style: AppTextStyles.fieldLabel),
            if (widget.required) ...[
              const SizedBox(width: 3),
              const Text('*', style: TextStyle(color: Colors.red, fontWeight: FontWeight.w700)),
            ],
          ],
        ),
        const SizedBox(height: 8),
        AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          curve: Curves.easeOut,
          decoration: BoxDecoration(
            color: AppColors.fieldBackground,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(
              color: _isFocused ? AppColors.primary : AppColors.border,
              width: _isFocused ? 1.6 : 1,
            ),
          ),
          child: DropdownButtonFormField<String>(
            initialValue: widget.value,
            items: widget.items
                .map((e) => DropdownMenuItem(value: e, child: Text(e, style: AppTextStyles.fieldInput)))
                .toList(),
            onChanged: (v) {
              setState(() => _isFocused = false);
              widget.onChanged(v);
            },
            onTap: () => setState(() => _isFocused = true),
            validator: widget.validator,
            icon: const Icon(Icons.keyboard_arrow_down_rounded, color: AppColors.textGray),
            isExpanded: true,
            dropdownColor: AppColors.white,
            borderRadius: BorderRadius.circular(14),
            style: AppTextStyles.fieldInput,
            decoration: InputDecoration(
              hintText: widget.hint,
              hintStyle: AppTextStyles.fieldHint,
              border: InputBorder.none,
              isDense: true,
              contentPadding: const EdgeInsets.symmetric(vertical: 16, horizontal: 16),
            ),
          ),
        ),
      ],
    );
  }
}