import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'core/router/app_router.dart';
import 'core/theme/app_theme.dart';
import 'ui/settings/settings_view_model.dart';

class DishCatalogApp extends StatefulWidget {
  const DishCatalogApp({super.key});

  @override
  State<DishCatalogApp> createState() => _DishCatalogAppState();
}

class _DishCatalogAppState extends State<DishCatalogApp> {
  final _router = AppRouter();

  @override
  Widget build(BuildContext context) {
    final themeMode = context.select<SettingsViewModel, ThemeMode>(
      (s) => s.themeMode,
    );
    return MaterialApp.router(
      title: 'Каталог блюд',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light(),
      darkTheme: AppTheme.dark(),
      themeMode: themeMode,
      routerConfig: _router.config(),
    );
  }
}
