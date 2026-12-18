import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'app.dart';
import 'data/db/app_database.dart';
import 'data/repositories/catalog_repository.dart';
import 'data/repositories/favorites_repository.dart';
import 'data/repositories/settings_repository.dart';
import 'ui/settings/settings_view_model.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final prefs = await SharedPreferences.getInstance();
  final db = AppDatabase();
  final settings = SettingsViewModel(SettingsRepository(prefs));
  await settings.registerLaunch();

  runApp(
    MultiProvider(
      providers: [
        Provider<AppDatabase>.value(value: db),
        Provider(create: (_) => CatalogRepository()),
        Provider(create: (_) => FavoritesRepository(db)),
        ChangeNotifierProvider.value(value: settings),
      ],
      child: const DishCatalogApp(),
    ),
  );
}
