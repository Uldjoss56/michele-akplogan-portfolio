part of 'home_screen.dart';

class HomeMobile extends StatefulWidget {
  const HomeMobile({super.key});

  @override
  State<HomeMobile> createState() => _HomeMobileState();
}

class _HomeMobileState extends State<HomeMobile> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(left: 10.w, top: 10.h, right: 10.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(height: 1.w),
          Text(
            "Je suis  ",
            style: Theme.of(
              context,
            ).textTheme.headlineSmall?.copyWith(color: myBlackAA),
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
          SizedBox(height: 1.w),
          DefaultTextStyle(
            style: Theme.of(
              context,
            ).textTheme.bodyLarge!.copyWith(color: mySecondary),
            child: AnimatedTextKit(
              animatedTexts: [
                TypewriterAnimatedText('Manager Stratégique & Opérationnel'),
                TypewriterAnimatedText('IT Manager / Manager Technologique'),
                TypewriterAnimatedText(
                  'Business & Développement Organisationnel',
                ),
              ],
              repeatForever: true,
            ),
          ),
          SizedBox(height: 2.w),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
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
              const EntranceFader(
                offset: Offset(0, 0),
                delay: Duration(seconds: 1),
                duration: Duration(milliseconds: 800),
                child: ZoomAnimations(),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
