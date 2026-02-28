import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:portfolio_michele_akplogan/core/res/responsive.dart';
import 'package:portfolio_michele_akplogan/core/widgets/custom_blur_container.dart';
import 'package:portfolio_michele_akplogan/core/widgets/custom_rich_text.dart';
import 'package:portfolio_michele_akplogan/core/widgets/img_wid.dart';

class Footer extends StatelessWidget {
  const Footer({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomBlurContainer(
      borderRadius: BorderRadius.zero,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: CustomRichText(
              maxLines: 3,
              textAlign: TextAlign.center,
              textSpan: TextSpan(
                children: [
                  TextSpan(
                    text: "© copyright 2026 ",
                    style: Theme.of(context).textTheme.labelSmall,
                  ),
                  TextSpan(
                    text: "by uldjoss56",
                    style: GoogleFonts.lusitana(fontWeight: FontWeight.w100),
                  ),
                  TextSpan(text: " ❤️", style: GoogleFonts.notoColorEmoji()),
                ],
                style: TextStyle(),
              ),
            ),
          ),
          !Responsive.isMobile(context)
              ? imageAsset("assets/imgs/logos/logo_01.png", width: 50)
              : SizedBox(),
        ],
      ),
    );
  }
}
