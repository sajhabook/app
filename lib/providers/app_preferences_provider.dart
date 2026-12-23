import 'dart:async';

import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'core_providers.dart';

const int _homeTabMax = 3;

class HomeTabNotifier extends StateNotifier<int> {
  HomeTabNotifier(this._prefs)
      : super(_clampTab(_prefs.getInt(_kHomeTab) ?? 0, _homeTabMax));

  final SharedPreferences _prefs;
  static const String _kHomeTab = 'sajhabook_home_tab';

  static int _clampTab(int index, int max) {
    if (index < 0) return 0;
    if (index > max) return max;
    return index;
  }

  void setTab(int index) {
    final next = _clampTab(index, _homeTabMax);
    state = next;
    unawaited(_prefs.setInt(_kHomeTab, next));
  }
}

final homeTabProvider = StateNotifierProvider<HomeTabNotifier, int>((ref) {
  return HomeTabNotifier(ref.watch(sharedPreferencesProvider));
});
