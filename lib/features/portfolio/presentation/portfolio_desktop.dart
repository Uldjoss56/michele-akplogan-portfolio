import 'package:flutter/material.dart';

import 'package:portfolio_michele_akplogan/core/constants/colors.dart';

import 'package:portfolio_michele_akplogan/core/utils/constant.dart';
import 'package:portfolio_michele_akplogan/core/widgets/project_card.dart';

import 'package:portfolio_michele_akplogan/features/contacts/data/data.dart';
import 'package:portfolio_michele_akplogan/features/portfolio/data/data.dart';
import 'package:sizer/sizer.dart';

class PortfolioDesktop extends StatefulWidget {
  const PortfolioDesktop({super.key});

  @override
  State<PortfolioDesktop> createState() => _PortfolioDesktopState();
}

class _PortfolioDesktopState extends State<PortfolioDesktop> {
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
            ).textTheme.headlineMedium?.copyWith(color: myBlack),
          ),
          SizedBox(height: 1.w),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 10.w),
            child: Text(
              "Voici quelques projets que j'ai réalisés durant mon parcours.",
              style: Theme.of(
                context,
              ).textTheme.bodyMedium?.copyWith(fontSize: 16),
            ),
          ),
          SizedBox(height: 2.w),
          Wrap(
            alignment: WrapAlignment.start,
            crossAxisAlignment: WrapCrossAlignment.start,
            runSpacing: 3.w,
            children: List.generate(projectData.length, (index) {
              final data = projectData[index];
              return ProjectCard(project: data);
            }),
          ),
          SizedBox(height: 3.w),
          OutlinedButton(
            onPressed: () => openURL(contactData[0]["url"] as String),
            child: const Padding(
              padding: EdgeInsets.all(8.0),
              child: Text(
                'See More',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
