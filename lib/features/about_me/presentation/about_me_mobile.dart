part of 'about_me_screen.dart';

class AboutMeMobile extends StatefulWidget {
  const AboutMeMobile({super.key});

  @override
  State<AboutMeMobile> createState() => _AboutMeMobileState();
}

class _AboutMeMobileState extends State<AboutMeMobile> {
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(color: myWhite),
      padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 10.h),
      child: Column(
        spacing: 5.h,
        children: [
          Row(
            spacing: 20,
            children: [
              Expanded(
                flex: 2,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Qui suis-je ?",
                      style: Theme.of(
                        context,
                      ).textTheme.headlineMedium?.copyWith(color: myBlackAA),
                    ),
                    SizedBox(height: 20),
                    Text(
                      aboutMe,
                      textAlign: TextAlign.justify,
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(),
                    ),
                  ],
                ),
              ),
              if (Responsive.isTablet(context))
                Expanded(
                  flex: 1,
                  child: Wrap(
                    crossAxisAlignment: WrapCrossAlignment.center,
                    alignment: WrapAlignment.center,
                    runAlignment: WrapAlignment.center,
                    spacing: 10,
                    runSpacing: 10,
                    children: List.generate(statData.length, (index) {
                      final data = statData[index];
                      return CustomBlurContainer(
                        paddingValue: 15,
                        borderRadius: BorderRadius.circular(10),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          spacing: 5,
                          children: [
                            Text(
                              data["number"]!,
                              style: Theme.of(context).textTheme.headlineMedium
                                  ?.copyWith(color: myPrimary),
                            ),
                            Text(
                              data["title"]!,
                              style: Theme.of(context).textTheme.bodySmall,
                            ),
                          ],
                        ),
                      );
                    }),
                  ),
                ),
            ],
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Expérience Professionnelle",
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(),
                  ),
                  SizedBox(height: 20),
                  Column(
                    children: List.generate(workExperienceData.length, (index) {
                      final data = workExperienceData[index];
                      return CustomContainerWithLine(
                        widgetToAdd: Column(
                          children: [
                            InfosTile(
                              date: data["period"],
                              title: data["title"],
                              otherInfos: data["enterprise"],
                            ),
                            SizedBox(height: 10),
                          ],
                        ),
                      );
                    }),
                  ),
                ],
              ),
              SizedBox(height: 30),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Mon Parcours Académique",
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(),
                  ),
                  SizedBox(height: 20),
                  Column(
                    children: List.generate(schoolExperienceData.length, (
                      index,
                    ) {
                      final data = schoolExperienceData[index];
                      return CustomContainerWithLine(
                        widgetToAdd: Column(
                          children: [
                            InfosTile(
                              date: data["period"],
                              title: data["title"],
                              otherInfos: data["enterprise"],
                            ),
                            SizedBox(height: 10),
                          ],
                        ),
                      );
                    }),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}
