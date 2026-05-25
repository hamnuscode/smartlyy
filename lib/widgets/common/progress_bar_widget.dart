import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../theme/app_colors.dart';

class ProgressBarWidget extends StatelessWidget {
  final List<String> steps;
  final int current;

  const ProgressBarWidget({
    super.key,
    required this.steps,
    required this.current,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: List.generate(steps.length, (i) {
            return Expanded(
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 300),
                height: 3,
                margin: EdgeInsets.only(right: i < steps.length - 1 ? 4 : 0),
                decoration: BoxDecoration(
                  color: i <= current ? AppColors.teal : AppColors.grey4,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            );
          }),
        ),
        const SizedBox(height: 5),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: List.generate(steps.length, (i) {
            return Text(
              steps[i],
              style: GoogleFonts.dmSans(
                fontSize: 9,
                color: i == current ? AppColors.teal : AppColors.grey3,
                fontWeight: i == current ? FontWeight.w700 : FontWeight.w400,
              ),
            );
          }),
        ),
      ],
    );
  }
}
