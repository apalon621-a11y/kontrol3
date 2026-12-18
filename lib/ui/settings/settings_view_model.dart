import 'package:flutter/material.dart';

import '../../data/repositories/settings_repository.dart';

/// ViewModel настроек: тема, счётчик запусков, последний раздел.
class SettingsViewModel extends ChangeNotifier {
  SettingsViewModel(this._repo)
    : _themeMode = _repo.themeMode,
      _launchCount = _repo.launchCount,
      previousSection = _repo.lastSection;

  final SettingsRepository _repo;

  ThemeMode _themeMode;
  int _launchCount;

  ThemeMode get themeMode => _themeMode;
  bool get isDark => _themeMode == ThemeMode.dark;
  int get launchCount => _launchCount;

  /// Раздел, открытый последним в прошлый раз (прочитан при запуске).
  final String? previousSection;

  Future<void> registerLaunch() async {
    _launchCount = await _repo.registerLaunch();
    notifyListeners();
  }

  Future<void> toggleTheme() async {
    _themeMode = isDark ? ThemeMode.light : ThemeMode.dark;
    notifyListeners();
    await _repo.setThemeMode(_themeMode);
  }

  Future<void> rememberSection(String section) => _repo.setLastSection(section);
}
