import 'package:flutter/material.dart';
import 'package:portfolio_michele_akplogan/core/constants/colors.dart';
import 'package:portfolio_michele_akplogan/core/utils/constant.dart';
import 'package:portfolio_michele_akplogan/core/widgets/custom_blur_container.dart';
import 'package:portfolio_michele_akplogan/core/widgets/img_wid.dart';
import 'package:portfolio_michele_akplogan/features/contacts/data/data.dart';
import 'package:sizer/sizer.dart';

class ContactDesktop extends StatelessWidget {
  const ContactDesktop({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 5.h),
      child: Row(
        children: [
          Expanded(
            child: Column(
              spacing: 20,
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

                Column(
                  spacing: 20,
                  children: List.generate(contacts.length, (index) {
                    final data = contacts[index];
                    return Row(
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
                                style: Theme.of(context).textTheme.bodyMedium
                                    ?.copyWith(color: myPrimary),
                              ),
                            ],
                          ),
                        ),
                      ],
                    );
                  }),
                ),
              ],
            ),
          ),
          Expanded(
            child: CustomBlurContainer(
              paddingValue: 40,
              child: Column(
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "Disponible sur les réseaux sociaux",
                              style: Theme.of(
                                context,
                              ).textTheme.titleLarge?.copyWith(fontSize: 12),
                            ),
                            SizedBox(height: 1.w),
                            Text(
                              "N'hésitez pas à me contacter via les plateformes ci-dessous pour discuter de vos besoins, poser des questions ou simplement échanger des idées.",
                              style: Theme.of(
                                context,
                              ).textTheme.bodyMedium?.copyWith(fontSize: 16),
                            ),
                            SizedBox(height: 2.w),
                          ],
                        ),
                      ),
                    ],
                  ),
                  Container(
                    color: Colors.white.withValues(alpha: 0.5),
                    height: 1,
                  ),
                  SizedBox(height: 2.w),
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
            ),
          ),
        ],
      ),
    );
  }
}
