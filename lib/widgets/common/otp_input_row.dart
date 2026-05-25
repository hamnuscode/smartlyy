import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../theme/app_colors.dart';

class OtpInputRow extends StatelessWidget {
  final List<String> digits;

  const OtpInputRow({super.key, required this.digits});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(6, (i) {
        final filled = i < digits.length && digits[i] != '•';
        final value = i < digits.length ? digits[i] : '•';
        return Container(
          width: 46,
          height: 56,
          margin: EdgeInsets.only(right: i < 5 ? 8 : 0),
          decoration: BoxDecoration(
            color: filled ? AppColors.tealBg : AppColors.grey6,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(
              color: filled ? AppColors.teal : AppColors.grey4,
              width: 2,
            ),
          ),
          alignment: Alignment.center,
          child: filled
              ? Text(
                  value,
                  style: GoogleFonts.dmSans(
                    fontSize: 22,
                    fontWeight: FontWeight.w700,
                    color: AppColors.black,
                  ),
                )
              : null,
        );
      }),
    );
  }
}
