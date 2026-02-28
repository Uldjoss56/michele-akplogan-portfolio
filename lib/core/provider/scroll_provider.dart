import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:scrollable_positioned_list/scrollable_positioned_list.dart';

final itemPositionsListenerProvider =
    Provider<ItemPositionsListener>((ref) {
  return ItemPositionsListener.create();
});

final scrollProvider =
    NotifierProvider<ScrollNotifier, ItemScrollController>(
  ScrollNotifier.new,
);

class ScrollNotifier extends Notifier<ItemScrollController> {
  @override
  ItemScrollController build() {
    return ItemScrollController();
  }

  void jumpTo(int index) {
    state.scrollTo(
      index: index,
      duration: const Duration(milliseconds: 500),
      curve: Curves.easeInOut,
    );
  }
}

final selectedIndexProvider =
    NotifierProvider<SelectedIndexNotifier, int>(
  SelectedIndexNotifier.new,
);

class SelectedIndexNotifier extends Notifier<int> {
  @override
  int build() => 0;

  void selectIndex(int index) {
    state = index;
  }
}

final drawerProvider =
    NotifierProvider<DrawerNotifier, GlobalKey<ScaffoldState>>(
  DrawerNotifier.new,
);

class DrawerNotifier extends Notifier<GlobalKey<ScaffoldState>> {
  @override
  GlobalKey<ScaffoldState> build() {
    return GlobalKey<ScaffoldState>();
  }

  void openDrawer() {
    state.currentState?.openDrawer();
  }

  void closeDrawer() {
    state.currentState?.closeDrawer();
  }
}
