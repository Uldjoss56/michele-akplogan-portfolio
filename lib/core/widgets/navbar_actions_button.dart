import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:portfolio_michele_akplogan/core/animations/entrance_fader.dart';
import 'package:portfolio_michele_akplogan/core/constants/colors.dart';
import 'package:portfolio_michele_akplogan/core/provider/scroll_provider.dart';

class NavBarActionButton extends ConsumerStatefulWidget {
  const NavBarActionButton({
    super.key,
    required this.label,
    required this.index,
  });

  final String label;
  final int index;

  @override
  ConsumerState<NavBarActionButton> createState() => _NavBarActionButtonState();
}

class _NavBarActionButtonState extends ConsumerState<NavBarActionButton> {
  bool isHover = false;
  @override
  Widget build(BuildContext context) {
    final scrollController = ref.watch(scrollProvider);

    final selectedIndex = ref.watch(selectedIndexProvider);
    final isSelected = selectedIndex == widget.index;

    return EntranceFader(
      offset: const Offset(0, -10),
      delay: const Duration(milliseconds: 1000),
      duration: const Duration(milliseconds: 250),
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
        decoration: BoxDecoration(
          gradient: isHover ? blueTurquois : null,
          borderRadius: BorderRadius.circular(5.0),
          boxShadow: isHover ? [primaryColorShadow] : null,
          border: Border.all(
            color: isSelected && !isHover ? myPrimary : Colors.transparent,
            width: 1.5,
          ),
        ),
        child: InkWell(
          onHover: (value) {
            setState(() => isHover = value);
          },
          onTap: () {
            ref.read(selectedIndexProvider.notifier).selectIndex(widget.index);
            scrollController.jumpTo(index: widget.index);
          },
          child: Container(
            margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
            padding: EdgeInsets.all(0),
            constraints: BoxConstraints(maxWidth: 70, minWidth: 70),
            child: Text(
              widget.label,
              maxLines: 1,
              overflow: TextOverflow.fade,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                fontSize: 13,
                fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
                color:
                    isHover
                        ? myWhite
                        : isSelected
                        ? myPrimary
                        : myBlack,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
