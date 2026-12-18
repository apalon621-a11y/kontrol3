import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';

part 'app_database.g.dart';

/// Таблица избранных блюд в SQLite.
@DataClassName('FavoriteDishRow')
class FavoriteDishes extends Table {
  IntColumn get dishId => integer()();
  TextColumn get title => text()();
  IntColumn get price => integer()();
  TextColumn get imageUrl => text()();
  TextColumn get category => text()();
  DateTimeColumn get addedAt => dateTime().withDefault(currentDateAndTime)();

  @override
  Set<Column> get primaryKey => {dishId};
}

@DriftDatabase(tables: [FavoriteDishes])
class AppDatabase extends _$AppDatabase {
  AppDatabase([QueryExecutor? executor])
    : super(executor ?? driftDatabase(name: 'dish_catalog'));

  @override
  int get schemaVersion => 1;
}
