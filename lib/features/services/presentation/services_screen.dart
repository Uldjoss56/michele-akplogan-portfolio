import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:portfolio_michele_akplogan/core/constants/colors.dart';
import 'package:portfolio_michele_akplogan/core/res/responsive.dart';
import 'package:portfolio_michele_akplogan/core/widgets/img_wid.dart';
import 'package:portfolio_michele_akplogan/features/services/data/data.dart';
import 'package:sizer/sizer.dart';

part 'services_desktop.dart';
part 'services_mobile.dart';
part 'widgets/_services_card.dart';

class ServicesScreen extends StatefulWidget {
  const ServicesScreen({super.key});

  @override
  State<ServicesScreen> createState() => _ServicesScreenState();
}

class _ServicesScreenState extends State<ServicesScreen> {
  @override
  Widget build(BuildContext context) {
    return Responsive(
      desktop: ServicesDesktop(),
      tablet: ServicesMobile(),
      mobile: ServicesMobile(),
    );
  }
}
