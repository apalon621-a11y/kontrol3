import '../models/dish.dart';
import '../sources/dish_catalog_source.dart';

/// Репозиторий каталога. Сейчас данные локальные, но экран об этом не знает.
class CatalogRepository {
  List<Dish> getDishes() => kDishes;
}
