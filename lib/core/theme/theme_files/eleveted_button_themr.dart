import 'package:flutter/material.dart';
import 'package:portfolio_michele_akplogan/core/constants/colors.dart';

class CustomElevatedButtonThemeData {
  CustomElevatedButtonThemeData._();

  static final ElevatedButtonThemeData elevatedButtonThemeDataLight =
      ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          elevation: 0,
          foregroundColor: myWhite,
          backgroundColor: mySecondary,
          disabledBackgroundColor: myGrey,
          disabledForegroundColor: myBlack55,
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 15),
          textStyle: const TextStyle(
            overflow: TextOverflow.ellipsis,
            fontSize: 16,
            color: myWhite,
            fontWeight: FontWeight.w600,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
        ),
      );

  static final ElevatedButtonThemeData elevatedButtonThemeDataDark =
      ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          elevation: 0,
          foregroundColor: myWhite,
          backgroundColor: mySecondary,
          disabledBackgroundColor: myGrey22,
          disabledForegroundColor: myGrey,
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 15),
          textStyle: const TextStyle(
            fontSize: 16,
            color: myWhite,
            fontWeight: FontWeight.w600,
          ),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        ),
      );
}
