import 'dart:async';

import 'package:flutter/foundation.dart';

import '../../data/models/dish.dart';
import '../../data/repositories/catalog_repository.dart';
import '../../data/repositories/favorites_repository.dart';

/// Результат попытки добавить блюдо в избранное.
enum AddResult { added, alreadyExists, failed }

/// ViewModel главного экрана: список блюд и добавление в избранное.
class CatalogViewModel extends ChangeNotifier {
  CatalogViewModel(this._catalog, this._favorites) {
    _dishes = _catalog.getDishes();
    _sub = _favorites.watchAll().listen((list) {
      _favoriteIds = list.map((d) => d.id).toSet();
      notifyListeners();
    });
  }

  final CatalogRepository _catalog;
  final FavoritesRepository _favorites;
  late final StreamSubscription<List<Dish>> _sub;

  List<Dish> _dishes = const [];
  Set<int> _favoriteIds = const {};

  List<Dish> get dishes => _dishes;
  bool isFavorite(Dish dish) => _favoriteIds.contains(dish.id);

  Future<AddResult> addToFavorites(Dish dish) async {
    try {
      if (await _favorites.contains(dish.id)) return AddResult.alreadyExists;
      await _favorites.add(dish);
      return AddResult.added;
    } catch (e, st) {
      debugPrint('addToFavorites failed: $e\n$st');
      return AddResult.failed;
    }
  }

  @override
  void dispose() {
    _sub.cancel();
    super.dispose();
  }
}
