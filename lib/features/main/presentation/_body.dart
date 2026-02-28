part of 'main_screen.dart';

class _Body extends ConsumerStatefulWidget {
  const _Body();

  @override
  ConsumerState<_Body> createState() => __BodyState();
}

class __BodyState extends ConsumerState<_Body> {
  @override
  void initState() {
    super.initState();

    final listener = ref.read(itemPositionsListenerProvider);

    listener.itemPositions.addListener(() {
      final positions = listener.itemPositions.value;

      if (positions.isNotEmpty) {
        // On récupère l'item le plus visible en haut
        final visibleItems =
            positions.where((item) => item.itemLeadingEdge >= 0).toList();

        if (visibleItems.isNotEmpty) {
          final minIndex =
              visibleItems
                  .reduce(
                    (a, b) => a.itemLeadingEdge < b.itemLeadingEdge ? a : b,
                  )
                  .index;

          ref.read(selectedIndexProvider.notifier).selectIndex(minIndex);
        }
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final scrollController = ref.watch(scrollProvider);
    final itemPositionsListener = ref.watch(itemPositionsListenerProvider);

    return ScrollablePositionedList.builder(
      padding: EdgeInsets.zero,
      itemCount: BodyUtils.views.length,
      itemBuilder: (context, index) => BodyUtils.views[index],
      itemScrollController: scrollController,
      itemPositionsListener: itemPositionsListener,
    );
  }
}
