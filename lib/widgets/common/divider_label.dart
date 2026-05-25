import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../theme/app_colors.dart';

class DividerLabel extends StatelessWidget {
  final String? label;

  const DividerLabel({super.key, this.label});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 16),
      child: Row(
        children: [
          Expanded(child: Container(height: 1, color: AppColors.grey5)),
          if (label != null) ...[
            const SizedBox(width: 10),
            Text(
              label!,
              style: GoogleFonts.dmSans(
                fontSize: 12,
                color: AppColors.grey3,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(width: 10),
          ],
          Expanded(child: Container(height: 1, color: AppColors.grey5)),
        ],
      ),
    );
  }
}
