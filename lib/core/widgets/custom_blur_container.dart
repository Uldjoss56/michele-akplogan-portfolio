import 'dart:ui';

import 'package:portfolio_michele_akplogan/core/constants/colors.dart';
import 'package:flutter/material.dart';

class CustomBlurContainer extends StatelessWidget {
  const CustomBlurContainer({
    super.key,
    this.child,
    this.paddingValue,
    this.borderRadius,
  });
  final double? paddingValue;
  final BorderRadiusGeometry? borderRadius;
  final Widget? child;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: borderRadius ?? BorderRadius.circular(20.0),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 5.0, sigmaY: 5.0),
        child: Container(
          padding: EdgeInsets.all(paddingValue ?? 20),
          decoration: BoxDecoration(gradient: blueTurquois01),
          child: child,
        ),
      ),
    );
  }
}
