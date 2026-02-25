import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'app_colors.dart';

class AppStyles {
  AppStyles._();

  static TextStyle appBarTitle = GoogleFonts.playfairDisplay(
    color: AppColors.rBlack,
    fontWeight: FontWeight.normal,
  );

  static TextStyle arabicTitle = GoogleFonts.playfairDisplay(
    fontSize: 35,
    fontWeight: FontWeight.bold,
    color: AppColors.rWhite,
  );

  static TextStyle mainTitleWhite = GoogleFonts.playfairDisplay(
    fontSize: 22,
    fontWeight: FontWeight.bold,
    color: AppColors.rWhite,
  );

  static TextStyle timerText = GoogleFonts.dmSans(
    fontWeight: FontWeight.bold,
    color: AppColors.rViolet,
  );

  static TextStyle counterText = GoogleFonts.dmSans(
    fontSize: 40,
    fontWeight: FontWeight.bold,
    color: AppColors.rWhite,
  );

  static TextStyle stopButtonText = GoogleFonts.dmSans(
    fontWeight: FontWeight.bold,
    color: AppColors.rViolet,
  );

  static TextStyle themeTitle = GoogleFonts.playfairDisplay(
    fontSize: 18,
    fontWeight: FontWeight.bold,
  );
}
