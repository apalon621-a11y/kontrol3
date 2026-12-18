import 'package:drift/drift.dart';

import '../db/app_database.dart';
import '../models/dish.dart';

/// Репозиторий избранного: чтение, добавление, удаление через drift.
class FavoritesRepository {
  FavoritesRepository(this._db);

  final AppDatabase _db;

  /// Список избранного, обновляется сам при каждом изменении таблицы.
  Stream<List<Dish>> watchAll() {
    final query = _db.select(_db.favoriteDishes)
      ..orderBy([(t) => OrderingTerm.desc(t.addedAt)]);
    return query.watch().map((rows) => rows.map(_toDish).toList());
  }

  Future<bool> contains(int dishId) async {
    final row = await (_db.select(
      _db.favoriteDishes,
    )..where((t) => t.dishId.equals(dishId))).getSingleOrNull();
    return row != null;
  }

  Future<void> add(Dish dish) {
    return _db
        .into(_db.favoriteDishes)
        .insertOnConflictUpdate(
          FavoriteDishesCompanion.insert(
            dishId: Value(dish.id),
            title: dish.title,
            price: dish.price,
            imageUrl: dish.imageUrl,
            category: dish.category,
          ),
        );
  }

  Future<void> remove(int dishId) {
    return (_db.delete(
      _db.favoriteDishes,
    )..where((t) => t.dishId.equals(dishId))).go();
  }

  Dish _toDish(FavoriteDishRow row) => Dish(
    id: row.dishId,
    title: row.title,
    price: row.price,
    imageUrl: row.imageUrl,
    category: row.category,
  );
}
