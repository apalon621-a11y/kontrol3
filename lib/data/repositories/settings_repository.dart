import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Простые настройки в shared_preferences:
/// тема, количество запусков, последний открытый раздел меню.
class SettingsRepository {
  SettingsRepository(this._prefs);

  final SharedPreferences _prefs;

  static const _kThemeMode = 'theme_mode';
  static const _kLaunchCount = 'launch_count';
  static const _kLastSection = 'last_section';

  ThemeMode get themeMode =>
      ThemeMode.values.asNameMap()[_prefs.getString(_kThemeMode)] ??
      ThemeMode.light;

  Future<void> setThemeMode(ThemeMode mode) =>
      _prefs.setString(_kThemeMode, mode.name);

  int get launchCount => _prefs.getInt(_kLaunchCount) ?? 0;

  /// Увеличивает счётчик запусков и возвращает новое значение.
  Future<int> registerLaunch() async {
    final next = launchCount + 1;
    await _prefs.setInt(_kLaunchCount, next);
    return next;
  }

  String? get lastSection => _prefs.getString(_kLastSection);

  Future<void> setLastSection(String section) =>
      _prefs.setString(_kLastSection, section);
}
