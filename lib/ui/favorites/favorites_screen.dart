import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/router/app_router.dart';
import '../../core/theme/app_theme.dart';
import '../../data/models/dish.dart';
import '../../data/repositories/favorites_repository.dart';
import '../catalog/widgets/dish_card.dart';
import '../shell/app_drawer.dart';
import 'favorites_view_model.dart';

/// Экран 2: «Избранное» — блюда, сохранённые в drift.
@RoutePage()
class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (ctx) => FavoritesViewModel(ctx.read<FavoritesRepository>()),
      child: const _FavoritesView(),
    );
  }
}

class _FavoritesView extends StatelessWidget {
  const _FavoritesView();

  Future<void> _remove(BuildContext context, Dish dish) async {
    final vm = context.read<FavoritesViewModel>();
    final messenger = ScaffoldMessenger.of(context);
    await vm.remove(dish);
    messenger
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text('«${dish.title}» удалено из избранного'),
          action: SnackBarAction(
            label: 'Вернуть',
            onPressed: () => vm.restore(dish),
          ),
        ),
      );
  }

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<FavoritesViewModel>();
    final scheme = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;

    Widget body;
    if (vm.isLoading) {
      body = const Center(child: CircularProgressIndicator());
    } else if (vm.error != null) {
      body = Center(child: Text(vm.error!));
    } else if (vm.items.isEmpty) {
      body = _EmptyState(
        onOpenCatalog: () => context.router.navigate(const CatalogRoute()),
      );
    } else {
      body = ListView.separated(
        padding: const EdgeInsets.fromLTRB(16, 0, 16, 24),
        itemCount: vm.items.length + 1,
        separatorBuilder: (_, _) => const SizedBox(height: 10),
        itemBuilder: (context, i) {
          if (i == 0) {
            return Padding(
              padding: const EdgeInsets.fromLTRB(4, 4, 4, 4),
              child: Text(
                '${vm.items.length} ${_plural(vm.items.length)} · '
                'на ${formatPrice(vm.totalPrice)}',
                style: text.bodyMedium?.copyWith(
                  color: scheme.onSurfaceVariant,
                ),
              ),
            );
          }
          final dish = vm.items[i - 1];
          return Dismissible(
            key: ValueKey(dish.id),
            direction: DismissDirection.endToStart,
            background: Container(
              alignment: Alignment.centerRight,
              padding: const EdgeInsets.only(right: 24),
              decoration: BoxDecoration(
                color: scheme.errorContainer,
                borderRadius: BorderRadius.circular(18),
              ),
              child: Icon(Icons.delete_outline, color: scheme.onErrorContainer),
            ),
            onDismissed: (_) => _remove(context, dish),
            child: _FavoriteTile(
              dish: dish,
              onDelete: () => _remove(context, dish),
            ),
          );
        },
      );
    }

    return Scaffold(
      appBar: AppBar(title: const Text('Избранное')),
      drawer: const AppDrawer(current: AppSection.favorites),
      body: body,
    );
  }

  static String _plural(int n) {
    final m10 = n % 10, m100 = n % 100;
    if (m10 == 1 && m100 != 11) return 'блюдо';
    if (m10 >= 2 && m10 <= 4 && (m100 < 12 || m100 > 14)) return 'блюда';
    return 'блюд';
  }
}

class _FavoriteTile extends StatelessWidget {
  const _FavoriteTile({required this.dish, required this.onDelete});

  final Dish dish;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    return Card(
      clipBehavior: Clip.antiAlias,
      child: Row(
        children: [
          SizedBox(width: 92, height: 92, child: DishImage(url: dish.imageUrl)),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  dish.title,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: text.titleSmall?.copyWith(fontWeight: FontWeight.w600),
                ),
                const SizedBox(height: 2),
                Text(
                  dish.category,
                  style: text.bodySmall?.copyWith(
                    color: scheme.onSurfaceVariant,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  formatPrice(dish.price),
                  style: text.titleMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                    color: scheme.primary,
                  ),
                ),
              ],
            ),
          ),
          IconButton(
            tooltip: 'Удалить из избранного',
            icon: const Icon(Icons.delete_outline),
            onPressed: onDelete,
          ),
          const SizedBox(width: 4),
        ],
      ),
    );
  }
}

class _EmptyState extends StatelessWidget {
  const _EmptyState({required this.onOpenCatalog});

  final VoidCallback onOpenCatalog;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.favorite_border, size: 56, color: scheme.primary),
            const SizedBox(height: 16),
            Text(
              'Здесь пока пусто',
              style: text.titleLarge?.copyWith(fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: 8),
            Text(
              'Нажмите на блюдо в каталоге и выберите «Сохранить», '
              'чтобы оно появилось здесь.',
              textAlign: TextAlign.center,
              style: text.bodyMedium?.copyWith(color: scheme.onSurfaceVariant),
            ),
            const SizedBox(height: 20),
            FilledButton.tonal(
              onPressed: onOpenCatalog,
              child: const Text('Открыть каталог'),
            ),
          ],
        ),
      ),
    );
  }
}
