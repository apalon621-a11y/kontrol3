import 'package:dish_catalog/app.dart';
import 'package:dish_catalog/data/db/app_database.dart';
import 'package:dish_catalog/data/repositories/catalog_repository.dart';
import 'package:dish_catalog/data/repositories/favorites_repository.dart';
import 'package:dish_catalog/data/repositories/settings_repository.dart';
import 'package:dish_catalog/data/sources/dish_catalog_source.dart';
import 'package:dish_catalog/ui/settings/settings_view_model.dart';
import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// drift работает с настоящим асинхронным кодом: даём ему отработать
/// вне «фейкового» времени теста, потом дорисовываем кадры.
Future<void> settle(WidgetTester tester) async {
  await tester.runAsync(
    () => Future<void>.delayed(const Duration(milliseconds: 50)),
  );
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('карточка → диалог → «Сохранить» → блюдо в «Избранном»', (
    tester,
  ) async {
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();
    final db = AppDatabase(NativeDatabase.memory());
    final repo = FavoritesRepository(db);
    Future<bool> inDb(int id) async =>
        (await tester.runAsync(() => repo.contains(id)))!;

    await tester.pumpWidget(
      MultiProvider(
        providers: [
          Provider(create: (_) => CatalogRepository()),
          Provider.value(value: repo),
          ChangeNotifierProvider(
            create: (_) => SettingsViewModel(SettingsRepository(prefs)),
          ),
        ],
        child: const DishCatalogApp(),
      ),
    );
    await settle(tester);

    // Главный экран открыт по умолчанию.
    expect(find.text('Каталог блюд'), findsOneWidget);
    final first = kDishes.first;

    // «Отменить» ничего не меняет.
    await tester.tap(find.text(first.title));
    await settle(tester);
    expect(find.byType(AlertDialog), findsOneWidget);
    await tester.tap(find.text('Отменить'));
    await settle(tester);
    expect(find.byType(AlertDialog), findsNothing);
    expect(await inDb(first.id), isFalse);

    // «Сохранить» добавляет в drift и показывает SnackBar.
    await tester.tap(find.text(first.title));
    await settle(tester);
    await tester.tap(find.text('Сохранить'));
    await settle(tester);
    expect(find.text('«${first.title}» добавлено в избранное'), findsOneWidget);
    expect(await inDb(first.id), isTrue);

    // Через Drawer — на экран «Избранное».
    await tester.tap(find.byTooltip('Open navigation menu'));
    await settle(tester);
    await tester.tap(find.text('Избранное'));
    await settle(tester);
    expect(find.widgetWithText(AppBar, 'Избранное'), findsOneWidget);
    expect(find.text(first.title), findsOneWidget);

    // Удаление.
    await tester.tap(find.byTooltip('Удалить из избранного'));
    await settle(tester);
    expect(find.text('Здесь пока пусто'), findsOneWidget);
    expect(await inDb(first.id), isFalse);

    // Снять дерево и закрыть базу, чтобы не осталось таймеров drift.
    await tester.pumpWidget(const SizedBox());
    db.close();
    await tester.pump(const Duration(seconds: 1));
  });
}
