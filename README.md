# Каталог блюд — контрольная работа по Flutter

Приложение для просмотра каталога блюд и списка избранного.

## Стек
- **Архитектура:** MVVM (Model — View — ViewModel), ViewModel на `ChangeNotifier` + `provider`.
- **Навигация:** `auto_route` (типобезопасные маршруты `CatalogRoute`, `FavoritesRoute`) + боковое меню `Drawer`.
- **drift (SQLite):** таблица `FavoriteDishes` — чтение, добавление, удаление избранного.
- **shared_preferences:** тема (светлая/тёмная), количество запусков, последний открытый раздел меню.

## Экраны
1. **Каталог блюд** (открывается при запуске) — `GridView` в 2 колонки, 24 блюда: фото (локальные assets), название, цена.
   Нажатие на карточку → `AlertDialog` «Добавить блюдо в избранное?»:
   «Сохранить» — запись в drift + `SnackBar`; «Отменить» — просто закрыть.
2. **Избранное** (через Drawer) — список сохранённых блюд из drift; удаление кнопкой или свайпом, «Вернуть» в SnackBar.

В Drawer также переключатель тёмной темы и счётчик запусков.

## Структура `lib/`
```
main.dart                  — запуск, создание БД, репозиториев, провайдеров
app.dart                   — MaterialApp.router, темы
core/router/               — AppRouter (auto_route) + сгенерированный app_router.gr.dart
core/theme/                — светлая/тёмная тема, форматирование цены
data/models/dish.dart      — Model
data/sources/              — статический список блюд
assets/images/dishes/      — 24 фото блюд (у каждого своё, работают без интернета; источник TheMealDB)
data/db/                   — база drift (app_database.dart + .g.dart)
data/repositories/         — каталог, избранное (drift), настройки (shared_preferences)
ui/catalog/                — CatalogScreen (View) + CatalogViewModel + карточка
ui/favorites/              — FavoritesScreen (View) + FavoritesViewModel
ui/settings/               — SettingsViewModel (тема, запуски)
ui/shell/app_drawer.dart   — боковое меню
```

## Запуск
```bash
flutter pub get
dart run build_runner build   # генерация кода drift и auto_route (уже сгенерирован)
flutter run
flutter test                  # 4 теста: каталог, drift, настройки, сценарий экранов
```

> Важно: путь к папке с кириллицей («контрол») ломает анализатор Dart и может мешать сборке.
> Если `flutter analyze`/сборка падают со странной ошибкой — переместите проект в папку
> с латинским именем, например `~/Projects/dish_catalog`.
