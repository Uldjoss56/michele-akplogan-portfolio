part of 'about_me_screen.dart';

class AboutMeDesktop extends StatefulWidget {
  const AboutMeDesktop({super.key});

  @override
  State<AboutMeDesktop> createState() => _AboutMeDesktopState();
}

class _AboutMeDesktopState extends State<AboutMeDesktop> {
  final Random random = Random();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 10.h),
      decoration: BoxDecoration(
        color: myWhite,
        image: const DecorationImage(
          image: AssetImage('assets/imgs/photos/background_01.jpg'),
          opacity: 0.2,
          fit: BoxFit.cover,
        ),
      ),
      child: Column(
        children: [
          Row(
            spacing: 20,
            children: [
              Container(
                width: 30.w,
                height: 45.h,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  image: const DecorationImage(
                    image: AssetImage(
                      'assets/imgs/photos/dg_pathinnov_michele.jpg',
                    ),
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              Expanded(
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
                    SizedBox(height: 20),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: List.generate(statData.length, (index) {
                        final data = statData[index];
                        return CustomBlurContainer(
                          paddingValue: 15,
                          borderRadius: BorderRadius.circular(10),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            spacing: 5,
                            children: [
                              Text(
                                data["number"]!,
                                style: Theme.of(context)
                                    .textTheme
                                    .headlineMedium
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
                  ],
                ),
              ),
            ],
          ),
          SizedBox(height: 30),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Center(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Expérience Professionnelle",
                        style:
                            Theme.of(context).textTheme.titleLarge?.copyWith(),
                      ),
                      SizedBox(height: 20),
                      Column(
                        children: List.generate(workExperienceData.length, (
                          index,
                        ) {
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
                ),
              ),
              SizedBox(width: 30),
              Expanded(
                child: Center(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Mon Parcours Académique",
                        style:
                            Theme.of(context).textTheme.titleLarge?.copyWith(),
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
                ),
              ),
            ],
          ),
          SizedBox(height: 40),
        ],
      ),
    );
  }
}
