import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/router/app_router.dart';
import '../settings/settings_view_model.dart';

/// Разделы бокового меню.
enum AppSection {
  catalog('Каталог'),
  favorites('Избранное');

  const AppSection(this.label);
  final String label;
}

/// Боковое меню: разделы + переключатель темы.
class AppDrawer extends StatelessWidget {
  const AppDrawer({super.key, required this.current});

  final AppSection current;

  void _go(BuildContext context, AppSection section) {
    Navigator.of(context).pop(); // закрыть Drawer
    context.read<SettingsViewModel>().rememberSection(section.name);
    if (section == current) return;
    final PageRouteInfo route = switch (section) {
      AppSection.catalog => const CatalogRoute(),
      AppSection.favorites => const FavoritesRoute(),
    };
    // navigate: откроет экран или вернётся к нему, если он уже в стеке.
    context.router.navigate(route);
  }

  @override
  Widget build(BuildContext context) {
    final settings = context.watch<SettingsViewModel>();
    final scheme = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;

    return NavigationDrawer(
      selectedIndex: current.index,
      onDestinationSelected: (i) => _go(context, AppSection.values[i]),
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(28, 24, 16, 8),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: scheme.primary,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Icon(Icons.restaurant, color: scheme.onPrimary),
              ),
              const SizedBox(height: 16),
              Text(
                'Каталог блюд',
                style: text.titleLarge?.copyWith(fontWeight: FontWeight.w700),
              ),
              const SizedBox(height: 4),
              Text(
                'Запусков приложения: ${settings.launchCount}',
                style: text.bodySmall?.copyWith(color: scheme.onSurfaceVariant),
              ),
              if (AppSection.values.asNameMap()[settings.previousSection]
                  case final prev?)
                Text(
                  'В прошлый раз открыт раздел: ${prev.label}',
                  style: text.bodySmall?.copyWith(
                    color: scheme.onSurfaceVariant,
                  ),
                ),
            ],
          ),
        ),
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 28, vertical: 8),
          child: Divider(),
        ),
        const NavigationDrawerDestination(
          icon: Icon(Icons.grid_view_outlined),
          selectedIcon: Icon(Icons.grid_view_rounded),
          label: Text('Каталог'),
        ),
        const NavigationDrawerDestination(
          icon: Icon(Icons.favorite_border),
          selectedIcon: Icon(Icons.favorite),
          label: Text('Избранное'),
        ),
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 28, vertical: 8),
          child: Divider(),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          child: SwitchListTile(
            secondary: Icon(
              settings.isDark
                  ? Icons.dark_mode_outlined
                  : Icons.light_mode_outlined,
            ),
            title: const Text('Тёмная тема'),
            value: settings.isDark,
            onChanged: (_) => settings.toggleTheme(),
          ),
        ),
      ],
    );
  }
}
