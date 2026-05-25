import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'app_colors.dart';

class AppTextStyles {
  AppTextStyles._();

  static TextStyle get base => GoogleFonts.dmSans();

  static TextStyle heading1 = GoogleFonts.dmSans(
    fontSize: 34,
    fontWeight: FontWeight.w900,
    color: AppColors.white,
    letterSpacing: -1.0,
  );

  static TextStyle heading2 = GoogleFonts.dmSans(
    fontSize: 26,
    fontWeight: FontWeight.w900,
    color: AppColors.black,
    letterSpacing: -0.5,
  );

  static TextStyle heading3 = GoogleFonts.dmSans(
    fontSize: 22,
    fontWeight: FontWeight.w900,
    color: AppColors.black,
  );

  static TextStyle heading4 = GoogleFonts.dmSans(
    fontSize: 20,
    fontWeight: FontWeight.w800,
    color: AppColors.black,
    letterSpacing: -0.4,
  );

  static TextStyle title = GoogleFonts.dmSans(
    fontSize: 16,
    fontWeight: FontWeight.w800,
    color: AppColors.black,
  );

  static TextStyle body = GoogleFonts.dmSans(
    fontSize: 15,
    fontWeight: FontWeight.w400,
    color: AppColors.black,
  );

  static TextStyle bodyMedium = GoogleFonts.dmSans(
    fontSize: 14,
    fontWeight: FontWeight.w500,
    color: AppColors.grey2,
  );

  static TextStyle label = GoogleFonts.dmSans(
    fontSize: 12,
    fontWeight: FontWeight.w700,
    color: AppColors.grey2,
    letterSpacing: 0.3,
  );

  static TextStyle labelCaps = GoogleFonts.dmSans(
    fontSize: 12,
    fontWeight: FontWeight.w700,
    color: AppColors.grey2,
    letterSpacing: 0.3,
  );

  static TextStyle caption = GoogleFonts.dmSans(
    fontSize: 11,
    fontWeight: FontWeight.w400,
    color: AppColors.grey3,
  );

  static TextStyle button = GoogleFonts.dmSans(
    fontSize: 15,
    fontWeight: FontWeight.w700,
    letterSpacing: 0.2,
  );

  static TextStyle buttonSmall = GoogleFonts.dmSans(
    fontSize: 13,
    fontWeight: FontWeight.w700,
  );
}
