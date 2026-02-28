part of '../services_screen.dart';

class _ServiceCard extends StatefulWidget {
  const _ServiceCard({required this.serviceData});

  final Map<String, dynamic> serviceData;

  @override
  _ServiceCardState createState() => _ServiceCardState();
}

class _ServiceCardState extends State<_ServiceCard> {
  bool isHover = false;

  @override
  Widget build(BuildContext context) {
    final data = widget.serviceData;
    return InkWell(
      hoverColor: Colors.transparent,
      splashColor: Colors.transparent,
      highlightColor: Colors.transparent,
      onTap: () {},
      onHover: (isHovering) {
        if (isHovering) {
          setState(() => isHover = true);
        } else {
          setState(() => isHover = false);
        }
      },
      child: Container(
        width: Responsive.isTablet(context) ? 400 : 300,
        padding: const EdgeInsets.symmetric(vertical: 20.0, horizontal: 20.0),
        decoration: BoxDecoration(
          gradient: isHover ? blueTurquois : null,
          borderRadius: BorderRadius.circular(15),
          boxShadow: isHover ? [primaryColorShadow] : null,
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ColorFiltered(
              colorFilter:
                  isHover
                      ? ColorFilter.mode(myWhite, BlendMode.srcIn)
                      : ColorFilter.mode(myPrimary, BlendMode.srcIn),
              child: imageAsset(data["icon"], height: 60),
            ),
            SizedBox(height: 3.w),
            Text(
              data["name"],
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                color: isHover ? myWhite : myPrimary,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 1.w),
            if (!Responsive.isDesktop(context))
              Expanded(
                child: Text(
                  data["description"],
                  textAlign: TextAlign.center,
                  maxLines: 10,
                  overflow: TextOverflow.ellipsis,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    fontSize: 12,
                    color: isHover ? myGrey : myBlackAA,
                  ),
                ),
              )
            else
              Text(
                data["description"],
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  fontSize: 14,
                  color: isHover ? myWhiteAA : myBlackAA,
                ),
              ),
            SizedBox(height: 5),
            if (Responsive.isDesktop(context))
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: List.generate((data["tool"] as List).length, (index) {
                  final name = data["tool"][index];
                  return Row(
                    spacing: 10,
                    children: [
                      Icon(
                        Icons.toll_rounded,
                        size: 10,
                        color: isHover ? myWhite : mySecondary,
                      ),
                      Text(
                        name,
                        style: Theme.of(context).textTheme.labelLarge?.copyWith(
                          color: isHover ? myWhiteAA : myBlackAA,
                        ),
                      ),
                    ],
                  );
                }),
              ),
          ],
        ),
      ),
    );
  }
}
