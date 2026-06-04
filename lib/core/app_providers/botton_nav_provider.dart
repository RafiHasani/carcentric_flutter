import 'package:flutter_riverpod/flutter_riverpod.dart';

final appTabProvider = NotifierProvider<ButtomNavigationStateNotifier, AppTab>(
  ButtomNavigationStateNotifier.new,
);

enum AppTab { home, search, map, profile }

class ButtomNavigationStateNotifier extends Notifier<AppTab> {
  @override
  AppTab build() => AppTab.home;

  void select(AppTab tab) {
    if (state == tab) return;
    state = tab;
  }
}
