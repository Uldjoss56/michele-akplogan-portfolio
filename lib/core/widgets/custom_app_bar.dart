import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:portfolio_michele_akplogan/core/constants/colors.dart';
import 'package:portfolio_michele_akplogan/core/provider/scroll_provider.dart';
import 'package:portfolio_michele_akplogan/core/res/responsive.dart';
import 'package:portfolio_michele_akplogan/core/widgets/custom_rich_text.dart';
import 'package:portfolio_michele_akplogan/core/widgets/img_wid.dart';
import 'package:portfolio_michele_akplogan/core/widgets/navbar_actions_button.dart';
import 'package:portfolio_michele_akplogan/features/data/data.dart';
import 'package:sizer/sizer.dart';

class CustomAppBar extends ConsumerWidget {
  const CustomAppBar({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Responsive(
      desktop: _navbarDesktop(context, ref),
      mobile: _navBarTablet(context, ref),
      tablet: _navBarTablet(context, ref),
    );
  }

  _navbarDesktop(BuildContext context, WidgetRef ref) {
    final screenSize = MediaQuery.of(context).size;

    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: screenSize.width / 8,
        vertical: 10,
      ),
      child: Row(
        children: [
          CustomRichText(
            textSpan: TextSpan(
              style: Theme.of(context).textTheme.headlineMedium,
              children: [
                TextSpan(
                  text: "Michèle ",
                  style: Theme.of(context).textTheme.headlineMedium!.copyWith(
                    color: myBlack,
                    fontFamily: GoogleFonts.lusitana().fontFamily,
                  ),
                ),
                TextSpan(
                  text: "Akplogan",
                  style: Theme.of(context).textTheme.headlineMedium!.copyWith(
                    color: mySecondary,
                    fontFamily: GoogleFonts.lusitana().fontFamily,
                  ),
                ),
              ],
            ),
          ),
          const Spacer(),
          ...appBarSectionData.asMap().entries.map((e) {
            return NavBarActionButton(label: e.value["name"], index: e.key);
          }),
        ],
      ),
    );
  }

  _navBarTablet(BuildContext context, WidgetRef ref) {
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: Responsive.isTablet(context) ? 10.w : 10,
        vertical: 10,
      ),
      child: Row(
        children: [
          IconButton(
            // highlightColor: myWhiteAA,
            onPressed: () {
              ref.read(drawerProvider.notifier).openDrawer();
            },
            icon: imageAsset(
              'assets/imgs/icons/menu.png',
              fit: BoxFit.contain,
              height: 20,
            ),
          ),
          const Spacer(),
          CustomRichText(
            textSpan: TextSpan(
              style: Theme.of(context).textTheme.headlineMedium,
              children: [
                TextSpan(
                  text: "Michèle ",
                  style: Theme.of(context).textTheme.headlineMedium!.copyWith(
                    color: mySecondary,
                    fontFamily: GoogleFonts.lusitana().fontFamily,
                  ),
                ),
                TextSpan(
                  text: "Akplogan",
                  style: Theme.of(context).textTheme.headlineMedium!.copyWith(
                    color: myBlack,
                    fontFamily: GoogleFonts.lusitana().fontFamily,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
