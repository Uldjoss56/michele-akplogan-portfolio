part of 'services_screen.dart';

class ServicesDesktop extends StatefulWidget {
  const ServicesDesktop({super.key});

  @override
  State<ServicesDesktop> createState() => _ServicesDesktopState();
}

class _ServicesDesktopState extends State<ServicesDesktop> {
  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height;
    double width = MediaQuery.of(context).size.width;

    return Container(
      padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 10.h),
      decoration: BoxDecoration(
        color: myWhite,
        image: const DecorationImage(
          image: AssetImage('assets/imgs/photos/background_02.jpg'),
          opacity: 0.2,
          fit: BoxFit.cover,
        ),
      ),
      child: Column(
        children: [
          Text(
            "\nQue puis-je faire ?",
            style: Theme.of(
              context,
            ).textTheme.headlineMedium?.copyWith(color: myBlackAA),
          ),
          SizedBox(height: 1.w),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 10.w),
            child: Text(
              myServices,
              textAlign: TextAlign.justify,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(),
            ),
          ),
          SizedBox(height: 2.w),
          Wrap(
            spacing: width * 0.03,
            runSpacing: height * 0.05,
            alignment: WrapAlignment.center,
            crossAxisAlignment: WrapCrossAlignment.center,
            runAlignment: WrapAlignment.center,

            children:
                servicesData.map((element) {
                  return _ServiceCard(serviceData: element);
                }).toList(),
          ),
        ],
      ),
    );
  }
}
