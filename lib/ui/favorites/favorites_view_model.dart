import 'dart:async';

import 'package:flutter/foundation.dart';

import '../../data/models/dish.dart';
import '../../data/repositories/favorites_repository.dart';

/// ViewModel экрана «Избранное»: читает список из drift и удаляет блюда.
class FavoritesViewModel extends ChangeNotifier {
  FavoritesViewModel(this._repo) {
    _sub = _repo.watchAll().listen(
      (list) {
        _items = list;
        _isLoading = false;
        notifyListeners();
      },
      onError: (Object e) {
        _error = 'Не удалось загрузить избранное';
        _isLoading = false;
        notifyListeners();
      },
    );
  }

  final FavoritesRepository _repo;
  late final StreamSubscription<List<Dish>> _sub;

  List<Dish> _items = const [];
  bool _isLoading = true;
  String? _error;

  List<Dish> get items => _items;
  bool get isLoading => _isLoading;
  String? get error => _error;
  int get totalPrice => _items.fold(0, (sum, d) => sum + d.price);

  /// Сразу убираем из списка (нужно для Dismissible), потом из базы.
  Future<void> remove(Dish dish) {
    _items = _items.where((d) => d.id != dish.id).toList();
    notifyListeners();
    return _repo.remove(dish.id);
  }

  /// Возвращает блюдо обратно (для кнопки «Отменить» в SnackBar).
  Future<void> restore(Dish dish) => _repo.add(dish);

  @override
  void dispose() {
    _sub.cancel();
    super.dispose();
  }
}
