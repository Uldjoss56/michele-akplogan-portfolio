import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';

import 'package:portfolio_michele_akplogan/core/constants/colors.dart';

import 'package:portfolio_michele_akplogan/core/utils/constant.dart';
import 'package:portfolio_michele_akplogan/core/widgets/project_card.dart';

import 'package:portfolio_michele_akplogan/features/contacts/data/data.dart';
import 'package:portfolio_michele_akplogan/features/portfolio/data/data.dart';
import 'package:sizer/sizer.dart';

class PortfolioMobile extends StatefulWidget {
  const PortfolioMobile({super.key});

  @override
  State<PortfolioMobile> createState() => _PortfolioMobileState();
}

class _PortfolioMobileState extends State<PortfolioMobile> {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 10.h),
      child: Column(
        children: [
          Text(
            "\nProjets",
            style: Theme.of(
              context,
            ).textTheme.headlineMedium?.copyWith(color: myBlackAA),
          ),
          SizedBox(height: 3.w),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 10.w),
            child: Text(
              "Voici quelques projets que j'ai réalisés.",
              style: Theme.of(
                context,
              ).textTheme.bodyMedium?.copyWith(fontSize: 16),
            ),
          ),
          SizedBox(height: 5.w),
          CarouselSlider.builder(
            itemCount: projectData.length,
            itemBuilder:
                (BuildContext context, int itemIndex, int i) => Padding(
                  padding: const EdgeInsets.symmetric(vertical: 15.0),
                  child: ProjectCard(project: projectData[i]),
                ),
            options: CarouselOptions(
              height: 50.h,
              autoPlay: true,
              autoPlayInterval: const Duration(seconds: 5),
              enlargeCenterPage: true,
              autoPlayCurve: Curves.fastOutSlowIn,
              autoPlayAnimationDuration: const Duration(milliseconds: 800),
              enableInfiniteScroll: false,
            ),
          ),
          SizedBox(height: 3.w),
          OutlinedButton(
            onPressed: () => openURL(contactData[0]["url"] as String),
            child: const Padding(
              padding: EdgeInsets.all(8.0),
              child: Text(
                'See More',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
