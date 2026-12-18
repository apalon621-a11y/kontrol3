import 'package:flutter/material.dart';

import '../../../core/theme/app_theme.dart';
import '../../../data/models/dish.dart';

/// Карточка блюда: фото, название, цена.
class DishCard extends StatelessWidget {
  const DishCard({
    super.key,
    required this.dish,
    required this.isFavorite,
    required this.onTap,
  });

  final Dish dish;
  final bool isFavorite;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;

    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Expanded(
              child: Stack(
                fit: StackFit.expand,
                children: [
                  DishImage(url: dish.imageUrl),
                  if (isFavorite)
                    Positioned(
                      top: 8,
                      right: 8,
                      child: Container(
                        padding: const EdgeInsets.all(6),
                        decoration: BoxDecoration(
                          color: scheme.surface.withValues(alpha: 0.9),
                          shape: BoxShape.circle,
                        ),
                        child: Icon(
                          Icons.favorite,
                          size: 16,
                          color: scheme.primary,
                          semanticLabel: 'В избранном',
                        ),
                      ),
                    ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(12, 10, 12, 12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(
                    height: 40,
                    child: Text(
                      dish.title,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: text.titleSmall?.copyWith(
                        fontWeight: FontWeight.w600,
                        height: 1.25,
                      ),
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
          ],
        ),
      ),
    );
  }
}

/// Фото блюда: локальный файл из assets (или ссылка из сети) с заглушкой при ошибке.
class DishImage extends StatelessWidget {
  const DishImage({super.key, required this.url});

  final String url;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    Widget fallback(BuildContext context, Object error, StackTrace? stack) =>
        ColoredBox(
          color: scheme.surfaceContainerHighest,
          child: Icon(Icons.restaurant, color: scheme.onSurfaceVariant),
        );
    if (url.startsWith('http')) {
      return Image.network(url, fit: BoxFit.cover, errorBuilder: fallback);
    }
    return Image.asset(url, fit: BoxFit.cover, errorBuilder: fallback);
  }
}
