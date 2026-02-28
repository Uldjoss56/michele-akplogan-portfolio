import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:portfolio_michele_akplogan/core/constants/colors.dart';
import 'package:portfolio_michele_akplogan/core/provider/scroll_provider.dart';
import 'package:portfolio_michele_akplogan/core/res/responsive.dart';
import 'package:portfolio_michele_akplogan/core/widgets/img_wid.dart';
import 'package:portfolio_michele_akplogan/features/data/data.dart';

class SideNavMenu extends ConsumerStatefulWidget {
  const SideNavMenu({super.key});

  @override
  ConsumerState<SideNavMenu> createState() => _SideNavMenuState();
}

class _SideNavMenuState extends ConsumerState<SideNavMenu> {
  bool onExpending = true;

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;

    final scrollController = ref.watch(scrollProvider);

    final selectedIndex = ref.watch(selectedIndexProvider);

    return SizedBox(
      width: Responsive.isMobile(context) ? 250 : 300,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(0),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 5.0, sigmaY: 5.0),
          child: Container(
            width: 0.5 * screenWidth,
            color: myWhite,
            child: Column(
              spacing: 20,
              children: [
                SizedBox(height: 20),
                Padding(
                  padding: const EdgeInsets.symmetric(
                    vertical: 20,
                    horizontal: 20,
                  ),
                  child: Row(
                    spacing: 20,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      Expanded(
                        flex: 2,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "Michèle ",
                              style: Theme.of(
                                context,
                              ).textTheme.headlineMedium!.copyWith(
                                color: myBlack,
                                fontSize:
                                    Responsive.isMobile(context) ? 24 : 34,
                                fontFamily: GoogleFonts.lusitana().fontFamily,
                              ),
                            ),
                            Align(
                              alignment: Alignment.centerRight,
                              child: Text(
                                "Akplogan",
                                style: Theme.of(
                                  context,
                                ).textTheme.headlineMedium!.copyWith(
                                  color: mySecondary,
                                  fontSize:
                                      Responsive.isMobile(context) ? 24 : 34,
                                  fontFamily: GoogleFonts.lusitana().fontFamily,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      Expanded(
                        flex: 1,
                        child: IconButton(
                          icon: const Icon(
                            Icons.close_rounded,
                            color: myBlackAA,
                            weight: 30,
                            size: 30,
                          ),
                          onPressed: () => context.pop(),
                        ),
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: SingleChildScrollView(
                    child: Column(
                      children: [
                        ...appBarSectionData.asMap().entries.map((e) {
                          final isSelected = selectedIndex == e.key;
                          return Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: MaterialButton(
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10),
                                side: BorderSide(
                                  color:
                                      isSelected
                                          ? myPrimary
                                          : Colors.transparent,
                                  width: 2,
                                ),
                              ),
                              hoverColor: myPrimary11,
                              onPressed: () {
                                ref
                                    .read(selectedIndexProvider.notifier)
                                    .selectIndex(e.key);
                                scrollController.jumpTo(index: e.key);
                                Navigator.pop(context);
                              },
                              child: Padding(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 10,
                                  vertical: 10,
                                ),
                                child: Row(
                                  spacing: 10,
                                  children: [
                                    imageAsset(
                                      isSelected
                                          ? e.value["icon_active"]
                                          : e.value["icon"],
                                      color: isSelected ? myPrimary : myBlackAA,
                                      width: 20,
                                      height: 20,
                                    ),
                                    Expanded(
                                      child: Text(
                                        e.value["name"],
                                        style: Theme.of(
                                          context,
                                        ).textTheme.titleSmall?.copyWith(
                                          fontWeight:
                                              isSelected
                                                  ? FontWeight.bold
                                                  : FontWeight.normal,
                                          color: isSelected ? myPrimary : null,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          );
                        }),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
