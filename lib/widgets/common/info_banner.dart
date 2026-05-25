import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class InfoBanner extends StatelessWidget {
  final String text;
  final Color color;
  final Color backgroundColor;
  final double borderRadius;

  const InfoBanner({
    super.key,
    required this.text,
    required this.color,
    required this.backgroundColor,
    this.borderRadius = 12,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(borderRadius),
      ),
      child: Text(
        text,
        style: GoogleFonts.dmSans(
          fontSize: 12,
          color: color,
          height: 1.5,
        ),
      ),
    );
  }
}
