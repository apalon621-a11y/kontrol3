import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/theme/app_theme.dart';
import '../../data/models/dish.dart';
import '../../data/repositories/catalog_repository.dart';
import '../../data/repositories/favorites_repository.dart';
import '../shell/app_drawer.dart';
import 'catalog_view_model.dart';
import 'widgets/dish_card.dart';

/// Экран 1: «Каталог блюд» (открывается при запуске).
@RoutePage()
class CatalogScreen extends StatelessWidget {
  const CatalogScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (ctx) => CatalogViewModel(
        ctx.read<CatalogRepository>(),
        ctx.read<FavoritesRepository>(),
      ),
      child: const _CatalogView(),
    );
  }
}

class _CatalogView extends StatelessWidget {
  const _CatalogView();

  Future<void> _onDishTap(BuildContext context, Dish dish) async {
    final vm = context.read<CatalogViewModel>();
    final save = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        icon: const Icon(Icons.favorite_border),
        title: const Text('Добавить блюдо в избранное?'),
        content: Text(
          '${dish.title} · ${formatPrice(dish.price)}',
          textAlign: TextAlign.center,
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: const Text('Отменить'),
          ),
          FilledButton(
            onPressed: () => Navigator.of(ctx).pop(true),
            child: const Text('Сохранить'),
          ),
        ],
      ),
    );
    if (save != true) return;

    final result = await vm.addToFavorites(dish);
    if (!context.mounted) return;
    final message = switch (result) {
      AddResult.added => '«${dish.title}» добавлено в избранное',
      AddResult.alreadyExists => '«${dish.title}» уже в избранном',
      AddResult.failed => 'Не удалось сохранить. Попробуйте ещё раз',
    };
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(message)));
  }

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<CatalogViewModel>();
    final dishes = vm.dishes;

    return Scaffold(
      appBar: AppBar(title: const Text('Каталог блюд')),
      drawer: const AppDrawer(current: AppSection.catalog),
      body: GridView.builder(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          mainAxisSpacing: 14,
          crossAxisSpacing: 14,
          childAspectRatio: 0.68,
        ),
        itemCount: dishes.length,
        itemBuilder: (context, i) {
          final dish = dishes[i];
          return DishCard(
            dish: dish,
            isFavorite: vm.isFavorite(dish),
            onTap: () => _onDishTap(context, dish),
          );
        },
      ),
    );
  }
}
