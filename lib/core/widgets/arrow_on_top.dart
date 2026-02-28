import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:portfolio_michele_akplogan/core/animations/entrance_fader.dart';
import 'package:portfolio_michele_akplogan/core/constants/colors.dart';
import 'package:portfolio_michele_akplogan/core/provider/scroll_provider.dart';
import 'package:sizer/sizer.dart';

class ArrowOnTop extends ConsumerStatefulWidget {
  const ArrowOnTop({super.key});

  @override
  ArrowOnTopState createState() => ArrowOnTopState();
}

class ArrowOnTopState extends ConsumerState<ArrowOnTop> {
  bool isHover = false;
  @override
  Widget build(BuildContext context) {
    final scrollController = ref.watch(scrollProvider);

    return Positioned(
      bottom: 50,
      right: -7,
      child: EntranceFader(
        offset: const Offset(0, 20),
        child: Padding(
          padding: EdgeInsets.only(top: 0.025.h),
          child: InkWell(
            borderRadius: BorderRadius.circular(8.0),
            onTap: () => scrollController.jumpTo(index: 0),
            onHover: (isHovering) {
              if (isHovering) {
                setState(() => isHover = true);
              } else {
                setState(() => isHover = false);
              }
            },
            child: Container(
              decoration: BoxDecoration(
                gradient: !isHover ? buttonGradi : buttonGradi01,
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(8.0),
                  bottomLeft: Radius.circular(8.0),
                ),
              ),
              child: Icon(
                Icons.arrow_drop_up_outlined,
                color: myWhite,
                size: 5.h,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
