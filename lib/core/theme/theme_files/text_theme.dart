import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:portfolio_michele_akplogan/core/constants/colors.dart';

class CustomTextTheme {
  CustomTextTheme._();

  static final TextTheme textThemeLight = TextTheme(
    headlineLarge: GoogleFonts.manrope().copyWith(
      fontSize: 32.0,
      fontWeight: FontWeight.bold,
      color: myBlack,
    ),
    headlineMedium: GoogleFonts.manrope().copyWith(
      fontSize: 24.0,
      fontWeight: FontWeight.w600,
      color: myBlack,
    ),
    headlineSmall: GoogleFonts.manrope().copyWith(
      fontSize: 18.0,
      fontWeight: FontWeight.w600,
      color: myBlack,
    ),
    titleLarge: GoogleFonts.manrope().copyWith(
      fontSize: 16.0,
      fontWeight: FontWeight.w600,
      color: myBlack,
    ),
    titleMedium: GoogleFonts.manrope().copyWith(
      fontSize: 16.0,
      fontWeight: FontWeight.w500,
      color: myBlack,
    ),
    titleSmall: GoogleFonts.manrope().copyWith(
      fontSize: 16.0,
      fontWeight: FontWeight.w400,
      color: myBlack,
    ),
    bodyLarge: GoogleFonts.manrope().copyWith(
      fontSize: 14.0,
      fontWeight: FontWeight.w500,
      color: myBlack,
    ),
    bodyMedium: GoogleFonts.manrope().copyWith(
      fontSize: 14.0,
      fontWeight: FontWeight.normal,
      color: myBlack,
    ),
    bodySmall: GoogleFonts.manrope().copyWith(
      fontSize: 14.0,
      fontWeight: FontWeight.w500,
      color: myBlackAA,
    ),
    labelLarge: GoogleFonts.manrope().copyWith(
      fontSize: 12.0,
      fontWeight: FontWeight.normal,
      color: myBlack,
    ),
    labelMedium: GoogleFonts.manrope().copyWith(
      fontSize: 12.0,
      fontWeight: FontWeight.normal,
      color: myBlackAA,
    ),
    labelSmall: GoogleFonts.manrope().copyWith(
      fontSize: 12.0,
      fontWeight: FontWeight.normal,
      color: myBlack55,
    ),
  );

  static final TextTheme textThemeDark = TextTheme(
    headlineLarge: GoogleFonts.manrope().copyWith(
      fontSize: 32.0,
      fontWeight: FontWeight.bold,
      color: myWhite,
    ),
    headlineMedium: GoogleFonts.manrope().copyWith(
      fontSize: 24.0,
      fontWeight: FontWeight.w600,
      color: myWhite,
    ),
    headlineSmall: GoogleFonts.manrope().copyWith(
      fontSize: 18.0,
      fontWeight: FontWeight.w600,
      color: myWhite,
    ),
    titleLarge: GoogleFonts.manrope().copyWith(
      fontSize: 16.0,
      fontWeight: FontWeight.w600,
      color: myWhite,
    ),
    titleMedium: GoogleFonts.manrope().copyWith(
      fontSize: 16.0,
      fontWeight: FontWeight.w500,
      color: myWhite,
    ),
    titleSmall: GoogleFonts.manrope().copyWith(
      fontSize: 16.0,
      fontWeight: FontWeight.w400,
      color: myWhite,
    ),
    bodyLarge: GoogleFonts.manrope().copyWith(
      fontSize: 14.0,
      fontWeight: FontWeight.w500,
      color: myWhite,
    ),
    bodyMedium: GoogleFonts.manrope().copyWith(
      fontSize: 14.0,
      fontWeight: FontWeight.normal,
      color: myWhite,
    ),
    bodySmall: GoogleFonts.manrope().copyWith(
      fontSize: 14.0,
      fontWeight: FontWeight.w500,
      color: myWhiteAA,
    ),
    labelLarge: GoogleFonts.manrope().copyWith(
      fontSize: 12.0,
      fontWeight: FontWeight.normal,
      color: myWhite,
    ),
    labelMedium: GoogleFonts.manrope().copyWith(
      fontSize: 12.0,
      fontWeight: FontWeight.normal,
      color: myWhiteAA,
    ),
    labelSmall: GoogleFonts.manrope().copyWith(
      fontSize: 12.0,
      fontWeight: FontWeight.normal,
      color: myWhite55,
    ),
  );
}
