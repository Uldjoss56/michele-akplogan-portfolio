part of 'home_screen.dart';

class HomeDesktop extends StatefulWidget {
  const HomeDesktop({super.key});

  @override
  State<HomeDesktop> createState() => _HomeDesktopState();
}

class _HomeDesktopState extends State<HomeDesktop> {
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 90.h,
      child: Center(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 10.h),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              SizedBox(
                width: 55.w,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(height: 10),
                    Text(
                      "Je suis",
                      style: Theme.of(
                        context,
                      ).textTheme.bodyLarge?.copyWith(color: myBlackAA),
                    ),
                    CustomRichText(
                      textAlign: TextAlign.justify,
                      maxLines: 3,
                      textSpan: TextSpan(
                        children: [
                          TextSpan(
                            text: "Sourou Michèle",
                            style: Theme.of(context).textTheme.headlineMedium
                                ?.copyWith(color: myBlack),
                          ),
                          TextSpan(
                            text: "\nAKPLOGAN",
                            style: Theme.of(
                              context,
                            ).textTheme.headlineLarge?.copyWith(color: myBlack),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: 0.5.w),
                    DefaultTextStyle(
                      style: Theme.of(
                        context,
                      ).textTheme.bodyLarge!.copyWith(color: mySecondary),
                      child: AnimatedTextKit(
                        animatedTexts: [
                          TypewriterAnimatedText(
                            'Manager Stratégique & Opérationnel',
                          ),
                          TypewriterAnimatedText(
                            'IT Manager / Manager Technologique',
                          ),
                          TypewriterAnimatedText(
                            'Business & Développement Organisationnel',
                          ),
                        ],
                        repeatForever: true,
                      ),
                    ),
                    SizedBox(height: 1.5.w),
                    Padding(
                      padding: EdgeInsets.only(right: 10.w),
                      child: Text(
                        shortAboutMe,
                        textAlign: TextAlign.justify,
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                    ),
                    SizedBox(height: 3.w),
                    Container(
                      constraints: BoxConstraints(maxWidth: 180),
                      child: CustomElevatedButton(
                        label: "Télécharger CV",
                        onPressed: () {
                          html.window.open(
                            "https://drive.google.com/file/d/"
                                "1gSsnNc3B8L4vu5tFbWnfnjKSRhf3FUQL/"
                                "view?usp=drive_link",
                            "pdf",
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ),
              const ZoomAnimations(),
            ],
          ),
        ),
      ),
    );
  }
}
