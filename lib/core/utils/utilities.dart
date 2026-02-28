import 'package:flutter/material.dart';
import 'package:portfolio_michele_akplogan/core/widgets/footer.dart';
import 'package:portfolio_michele_akplogan/features/about_me/presentation/about_me_screen.dart';
import 'package:portfolio_michele_akplogan/features/contacts/presentation/contacts_screen.dart';
import 'package:portfolio_michele_akplogan/features/home/presentation/home_screen.dart';
import 'package:portfolio_michele_akplogan/features/portfolio/presentation/portfolio_screen.dart';
import 'package:portfolio_michele_akplogan/features/services/presentation/services_screen.dart';

class BodyUtils {
  static const List<Widget> views = [
    HomeScreen(),
    AboutMeScreen(),
    PortfolioScreen(),
    ServicesScreen(),
    ContactsScreen(),
    Footer(),
  ];
}
