part of 'home_screen.dart';

class HomeTab extends StatefulWidget {
  const HomeTab({super.key});

  @override
  State<HomeTab> createState() => _HomeTabState();
}

class _HomeTabState extends State<HomeTab> {
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 90.h,
      child: Stack(
        children: [
          Positioned(
            right: 10.w,
            bottom: 20.w,
            child: const EntranceFader(
              offset: Offset(0, 0),
              delay: Duration(seconds: 1),
              duration: Duration(milliseconds: 800),
              child: ZoomAnimations(),
            ),
          ),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 15.h),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: 1.w),
                Text(
                  "Je m'appelle  ",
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
                        style: Theme.of(
                          context,
                        ).textTheme.headlineMedium?.copyWith(color: myBlack),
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
                SizedBox(height: 25),
                Padding(
                  padding: EdgeInsets.only(right: 30.w),
                  child: Text(
                    shortAboutMe,
                    textAlign: TextAlign.justify,
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                ),
                SizedBox(height: 20),
                Container(
                  constraints: BoxConstraints(maxWidth: 150),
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
        ],
      ),
    );
  }
}
