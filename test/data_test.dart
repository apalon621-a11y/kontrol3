import 'package:dish_catalog/data/db/app_database.dart';
import 'package:dish_catalog/data/repositories/favorites_repository.dart';
import 'package:dish_catalog/data/repositories/settings_repository.dart';
import 'package:dish_catalog/data/sources/dish_catalog_source.dart';
import 'package:dish_catalog/ui/settings/settings_view_model.dart';
import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  test('в каталоге минимум 20 блюд с уникальными id', () {
    expect(kDishes.length, greaterThanOrEqualTo(20));
    expect(kDishes.map((d) => d.id).toSet().length, kDishes.length);
  });

  group('FavoritesRepository (drift)', () {
    late AppDatabase db;
    late FavoritesRepository repo;

    setUp(() {
      db = AppDatabase(NativeDatabase.memory());
      repo = FavoritesRepository(db);
    });
    tearDown(() => db.close());

    test('добавление, чтение, удаление', () async {
      await repo.add(kDishes[0]);
      await repo.add(kDishes[1]);
      await repo.add(kDishes[0]); // повтор не создаёт дубль
      expect((await repo.watchAll().first).length, 2);
      expect(await repo.contains(kDishes[0].id), isTrue);

      await repo.remove(kDishes[0].id);
      final left = await repo.watchAll().first;
      expect(left.map((d) => d.id), [kDishes[1].id]);
    });
  });

  test('настройки: тема и счётчик запусков сохраняются', () async {
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();
    final vm = SettingsViewModel(SettingsRepository(prefs));
    await vm.registerLaunch();
    await vm.registerLaunch();
    await vm.toggleTheme();

    final again = SettingsViewModel(SettingsRepository(prefs));
    expect(again.launchCount, 2);
    expect(again.themeMode, ThemeMode.dark);
  });
}
