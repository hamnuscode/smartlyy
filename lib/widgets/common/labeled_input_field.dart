import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../theme/app_colors.dart';

class LabeledInputField extends StatelessWidget {
  final String? label;
  final String? placeholder;
  final String? value;
  final String? hint;
  final String? prefixIcon;

  const LabeledInputField({
    super.key,
    this.label,
    this.placeholder,
    this.value,
    this.hint,
    this.prefixIcon,
  });

  @override
  Widget build(BuildContext context) {
    final hasValue = value != null && value!.isNotEmpty;
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (label != null) ...[
            Text(
              label!.toUpperCase(),
              style: GoogleFonts.dmSans(
                fontSize: 12,
                fontWeight: FontWeight.w700,
                color: AppColors.grey2,
                letterSpacing: 0.3,
              ),
            ),
            const SizedBox(height: 6),
          ],
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            decoration: BoxDecoration(
              color: AppColors.grey6,
              border: Border.all(
                color: hasValue ? AppColors.teal : AppColors.grey4,
                width: 1.5,
              ),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Row(
              children: [
                if (prefixIcon != null) ...[
                  Text(prefixIcon!, style: const TextStyle(fontSize: 18)),
                  const SizedBox(width: 10),
                ],
                Text(
                  hasValue ? value! : (placeholder ?? ''),
                  style: GoogleFonts.dmSans(
                    fontSize: 15,
                    color: hasValue ? AppColors.black : AppColors.grey4,
                  ),
                ),
              ],
            ),
          ),
          if (hint != null) ...[
            const SizedBox(height: 4),
            Text(
              hint!,
              style: GoogleFonts.dmSans(
                fontSize: 11,
                color: AppColors.grey3,
              ),
            ),
          ],
        ],
      ),
    );
  }
}
