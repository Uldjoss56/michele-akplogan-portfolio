import 'package:flutter/material.dart';

const Color myPrimary = Color(0xFF2563EB);
const Color myPrimaryAA = Color(0xAA2563EB);
const Color myPrimary55 = Color(0x552563EB);
const Color myPrimary22 = Color(0x222563EB);
const Color myPrimary11 = Color(0x112563EB);

const Color mySecondary = Color(0xFF1E40AF);
const Color mySecondaryAA = Color(0xAA1E40AF);
const Color mySecondary55 = Color(0x551E40AF);

const Color mySurface = Color(0xFFF1F5F9);
const Color mySurfaceAA = Color(0xAAF1F5F9);
const Color mySurface55 = Color(0x55F1F5F9);

const Color myTurquois = Color(0xFF0084A6);
const Color myTurquoisAA = Color(0xAA0084A6);
const Color myTurquois55 = Color(0x550084A6);
const Color myTurquois22 = Color(0x220084A6);
const Color myTurquois11 = Color(0x110084A6);

const Color myBlueBackground = Color(0xFF000C1C);
const Color myBlueBackgroundAA = Color(0xAA000C1C);
const Color myBlueBackground55 = Color(0x55000C1C);
const Color myBlueBackground22 = Color(0x22000C1C);

const Color myGrey = Color(0xFFD9D9D9);
const Color myGreyAA = Color(0xAAD9D9D9);
const Color myGrey55 = Color(0x55D9D9D9);
const Color myGrey22 = Color(0x22D9D9D9);

const Color myBlack = Color(0xFF0F172A);
const Color myBlackAA = Color(0xAA0F172A);
const Color myBlack55 = Color(0x550F172A);
const Color myBlack22 = Color(0x220F172A);

const Color myWhite = Color(0xFFFEFEFE);
const Color myWhiteAA = Color(0xAAFEFEFE);
const Color myWhite55 = Color(0x55FEFEFE);
const Color myWhite22 = Color(0x22FEFEFE);

BoxShadow primaryColorShadow = BoxShadow(
  color: myTurquois.withAlpha(100),
  blurRadius: 12.0,
  offset: const Offset(0.0, 0.0),
);

BoxShadow blackColorShadow = BoxShadow(
  color: Colors.black.withAlpha(100),
  blurRadius: 12.0,
  offset: const Offset(0.0, 0.0),
);

const grayBack = LinearGradient(
  begin: Alignment.topLeft,
  end: Alignment.bottomRight,
  colors: [Color(0XAA2E2D36), Color(0XAA11101D)],
);

const grayWhite = LinearGradient(
  begin: Alignment.topLeft,
  end: Alignment.bottomRight,
  colors: [myWhiteAA, Color(0xAAF3F2FF)],
);

const blueTurquois = LinearGradient(
  begin: Alignment.centerLeft,
  end: Alignment.centerRight,
  colors: [mySecondaryAA, myTurquoisAA],
);

const blueTurquois01 = LinearGradient(
  begin: Alignment.centerLeft,
  end: Alignment.centerRight,
  colors: [myPrimary11, myTurquois22],
);

const buttonGradi = LinearGradient(
  begin: Alignment.topCenter,
  end: Alignment.bottomCenter,
  colors: [myTurquois, mySecondary],
);
const buttonGradi01 = LinearGradient(
  begin: Alignment.topCenter,
  end: Alignment.bottomCenter,
  colors: [mySecondary, myTurquois],
);
