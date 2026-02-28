import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:portfolio_michele_akplogan/core/constants/colors.dart';
import 'package:portfolio_michele_akplogan/core/provider/scroll_provider.dart';
import 'package:portfolio_michele_akplogan/core/res/responsive.dart';
import 'package:portfolio_michele_akplogan/core/utils/utilities.dart';
import 'package:portfolio_michele_akplogan/core/widgets/arrow_on_top.dart';
import 'package:portfolio_michele_akplogan/core/widgets/custom_app_bar.dart';
import 'package:portfolio_michele_akplogan/core/widgets/drawer.dart';
import 'package:scrollable_positioned_list/scrollable_positioned_list.dart';
import 'package:sizer/sizer.dart';

part '_body.dart';

class MainScreen extends ConsumerStatefulWidget {
  const MainScreen({super.key});

  @override
  ConsumerState<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends ConsumerState<MainScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: ref.watch(drawerProvider),
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(120),
        child: CustomAppBar(),
      ),
      drawer:
          !Responsive.isDesktop(context)
              ? Hero(tag: "app_bar", child: SideNavMenu())
              : null,
      body: Stack(
        children: [
          Align(
            alignment: Alignment.center,
            child: Container(
              width: 100.w,
              height: 100.h,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [myTurquois22, myPrimary11],
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                ),
              ),
            ),
          ),
          _Body(),
          ArrowOnTop(),
        ],
      ),
    );
  }
}
