import 'package:flutter/material.dart';
import 'package:portfolio_michele_akplogan/core/constants/colors.dart';

class CustomContainerWithLine extends StatelessWidget {
  const CustomContainerWithLine({super.key, required this.widgetToAdd});

  final Widget widgetToAdd;

  @override
  Widget build(context) {
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Column(
            children: [
              Container(
                height: 30,
                width: 30,
                decoration: BoxDecoration(
                  color: myTurquois,
                  shape: BoxShape.circle,
                ),
              ),
              Expanded(
                child: Container(
                  width: 3,
                  decoration: BoxDecoration(
                    color: myBlack22,
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
              ),
            ],
          ),
          SizedBox(width: 10),
          Expanded(child: widgetToAdd),
        ],
      ),
    );
  }
}
