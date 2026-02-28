import 'package:flutter/material.dart';

import 'package:portfolio_michele_akplogan/core/constants/colors.dart';
import 'package:portfolio_michele_akplogan/core/res/responsive.dart';

import 'package:portfolio_michele_akplogan/core/utils/constant.dart';
import 'package:portfolio_michele_akplogan/core/widgets/img_wid.dart';

import 'package:portfolio_michele_akplogan/features/contacts/data/data.dart';
import 'package:sizer/sizer.dart';

class ContactMobileTab extends StatelessWidget {
  const ContactMobileTab({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 10.h),
      child: Column(
        spacing: 8.h,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "\nRestons en contact !".toUpperCase(),
                style: Theme.of(
                  context,
                ).textTheme.bodySmall?.copyWith(color: myBlackAA),
              ),
              Text(
                "Chaque projet est une opportunité de créer quelque chose de "
                "nouveau et d'excitant. ",
                style: Theme.of(
                  context,
                ).textTheme.headlineMedium?.copyWith(color: myBlack),
              ),
            ],
          ),
          Wrap(
            spacing: 20,
            runAlignment: WrapAlignment.center,
            runSpacing: 10,
            children: List.generate(contacts.length, (index) {
              final data = contacts[index];
              return SizedBox(
                width: Responsive.isTablet(context) ? 30.w : 60.w,
                child: Row(
                  spacing: 10,
                  children: [
                    Icon(
                      data["key"] == "email"
                          ? Icons.mail_rounded
                          : Icons.phone_rounded,
                      color: myPrimary,
                      size: 30,
                    ),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "${data["name"]}: ",
                            style: Theme.of(context).textTheme.bodySmall,
                          ),
                          Text(
                            data["value"] as String,
                            style: Theme.of(
                              context,
                            ).textTheme.bodyMedium?.copyWith(color: myPrimary),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              );
            }),
          ),

          Wrap(
            alignment: WrapAlignment.center,
            runSpacing: 50,
            spacing: 20,
            children: List.generate(contactData.length, (index) {
              final data = contactData[index];
              return InkWell(
                child: imageAsset(data["img"] as String, width: 30),
                onTap: () {
                  openURL(data["url"] as String);
                },
              );
            }),
          ),
        ],
      ),
    );
  }
}
