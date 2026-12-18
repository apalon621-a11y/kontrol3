// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $FavoriteDishesTable extends FavoriteDishes
    with TableInfo<$FavoriteDishesTable, FavoriteDishRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $FavoriteDishesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _dishIdMeta = const VerificationMeta('dishId');
  @override
  late final GeneratedColumn<int> dishId = GeneratedColumn<int>(
    'dish_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
    'title',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _priceMeta = const VerificationMeta('price');
  @override
  late final GeneratedColumn<int> price = GeneratedColumn<int>(
    'price',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _imageUrlMeta = const VerificationMeta(
    'imageUrl',
  );
  @override
  late final GeneratedColumn<String> imageUrl = GeneratedColumn<String>(
    'image_url',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _categoryMeta = const VerificationMeta(
    'category',
  );
  @override
  late final GeneratedColumn<String> category = GeneratedColumn<String>(
    'category',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _addedAtMeta = const VerificationMeta(
    'addedAt',
  );
  @override
  late final GeneratedColumn<DateTime> addedAt = GeneratedColumn<DateTime>(
    'added_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  @override
  List<GeneratedColumn> get $columns => [
    dishId,
    title,
    price,
    imageUrl,
    category,
    addedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'favorite_dishes';
  @override
  VerificationContext validateIntegrity(
    Insertable<FavoriteDishRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('dish_id')) {
      context.handle(
        _dishIdMeta,
        dishId.isAcceptableOrUnknown(data['dish_id']!, _dishIdMeta),
      );
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('price')) {
      context.handle(
        _priceMeta,
        price.isAcceptableOrUnknown(data['price']!, _priceMeta),
      );
    } else if (isInserting) {
      context.missing(_priceMeta);
    }
    if (data.containsKey('image_url')) {
      context.handle(
        _imageUrlMeta,
        imageUrl.isAcceptableOrUnknown(data['image_url']!, _imageUrlMeta),
      );
    } else if (isInserting) {
      context.missing(_imageUrlMeta);
    }
    if (data.containsKey('category')) {
      context.handle(
        _categoryMeta,
        category.isAcceptableOrUnknown(data['category']!, _categoryMeta),
      );
    } else if (isInserting) {
      context.missing(_categoryMeta);
    }
    if (data.containsKey('added_at')) {
      context.handle(
        _addedAtMeta,
        addedAt.isAcceptableOrUnknown(data['added_at']!, _addedAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {dishId};
  @override
  FavoriteDishRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return FavoriteDishRow(
      dishId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}dish_id'],
      )!,
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      price: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}price'],
      )!,
      imageUrl: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}image_url'],
      )!,
      category: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}category'],
      )!,
      addedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}added_at'],
      )!,
    );
  }

  @override
  $FavoriteDishesTable createAlias(String alias) {
    return $FavoriteDishesTable(attachedDatabase, alias);
  }
}

class FavoriteDishRow extends DataClass implements Insertable<FavoriteDishRow> {
  final int dishId;
  final String title;
  final int price;
  final String imageUrl;
  final String category;
  final DateTime addedAt;
  const FavoriteDishRow({
    required this.dishId,
    required this.title,
    required this.price,
    required this.imageUrl,
    required this.category,
    required this.addedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['dish_id'] = Variable<int>(dishId);
    map['title'] = Variable<String>(title);
    map['price'] = Variable<int>(price);
    map['image_url'] = Variable<String>(imageUrl);
    map['category'] = Variable<String>(category);
    map['added_at'] = Variable<DateTime>(addedAt);
    return map;
  }

  FavoriteDishesCompanion toCompanion(bool nullToAbsent) {
    return FavoriteDishesCompanion(
      dishId: Value(dishId),
      title: Value(title),
      price: Value(price),
      imageUrl: Value(imageUrl),
      category: Value(category),
      addedAt: Value(addedAt),
    );
  }

  factory FavoriteDishRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return FavoriteDishRow(
      dishId: serializer.fromJson<int>(json['dishId']),
      title: serializer.fromJson<String>(json['title']),
      price: serializer.fromJson<int>(json['price']),
      imageUrl: serializer.fromJson<String>(json['imageUrl']),
      category: serializer.fromJson<String>(json['category']),
      addedAt: serializer.fromJson<DateTime>(json['addedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'dishId': serializer.toJson<int>(dishId),
      'title': serializer.toJson<String>(title),
      'price': serializer.toJson<int>(price),
      'imageUrl': serializer.toJson<String>(imageUrl),
      'category': serializer.toJson<String>(category),
      'addedAt': serializer.toJson<DateTime>(addedAt),
    };
  }

  FavoriteDishRow copyWith({
    int? dishId,
    String? title,
    int? price,
    String? imageUrl,
    String? category,
    DateTime? addedAt,
  }) => FavoriteDishRow(
    dishId: dishId ?? this.dishId,
    title: title ?? this.title,
    price: price ?? this.price,
    imageUrl: imageUrl ?? this.imageUrl,
    category: category ?? this.category,
    addedAt: addedAt ?? this.addedAt,
  );
  FavoriteDishRow copyWithCompanion(FavoriteDishesCompanion data) {
    return FavoriteDishRow(
      dishId: data.dishId.present ? data.dishId.value : this.dishId,
      title: data.title.present ? data.title.value : this.title,
      price: data.price.present ? data.price.value : this.price,
      imageUrl: data.imageUrl.present ? data.imageUrl.value : this.imageUrl,
      category: data.category.present ? data.category.value : this.category,
      addedAt: data.addedAt.present ? data.addedAt.value : this.addedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('FavoriteDishRow(')
          ..write('dishId: $dishId, ')
          ..write('title: $title, ')
          ..write('price: $price, ')
          ..write('imageUrl: $imageUrl, ')
          ..write('category: $category, ')
          ..write('addedAt: $addedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(dishId, title, price, imageUrl, category, addedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is FavoriteDishRow &&
          other.dishId == this.dishId &&
          other.title == this.title &&
          other.price == this.price &&
          other.imageUrl == this.imageUrl &&
          other.category == this.category &&
          other.addedAt == this.addedAt);
}

class FavoriteDishesCompanion extends UpdateCompanion<FavoriteDishRow> {
  final Value<int> dishId;
  final Value<String> title;
  final Value<int> price;
  final Value<String> imageUrl;
  final Value<String> category;
  final Value<DateTime> addedAt;
  const FavoriteDishesCompanion({
    this.dishId = const Value.absent(),
    this.title = const Value.absent(),
    this.price = const Value.absent(),
    this.imageUrl = const Value.absent(),
    this.category = const Value.absent(),
    this.addedAt = const Value.absent(),
  });
  FavoriteDishesCompanion.insert({
    this.dishId = const Value.absent(),
    required String title,
    required int price,
    required String imageUrl,
    required String category,
    this.addedAt = const Value.absent(),
  }) : title = Value(title),
       price = Value(price),
       imageUrl = Value(imageUrl),
       category = Value(category);
  static Insertable<FavoriteDishRow> custom({
    Expression<int>? dishId,
    Expression<String>? title,
    Expression<int>? price,
    Expression<String>? imageUrl,
    Expression<String>? category,
    Expression<DateTime>? addedAt,
  }) {
    return RawValuesInsertable({
      if (dishId != null) 'dish_id': dishId,
      if (title != null) 'title': title,
      if (price != null) 'price': price,
      if (imageUrl != null) 'image_url': imageUrl,
      if (category != null) 'category': category,
      if (addedAt != null) 'added_at': addedAt,
    });
  }

  FavoriteDishesCompanion copyWith({
    Value<int>? dishId,
    Value<String>? title,
    Value<int>? price,
    Value<String>? imageUrl,
    Value<String>? category,
    Value<DateTime>? addedAt,
  }) {
    return FavoriteDishesCompanion(
      dishId: dishId ?? this.dishId,
      title: title ?? this.title,
      price: price ?? this.price,
      imageUrl: imageUrl ?? this.imageUrl,
      category: category ?? this.category,
      addedAt: addedAt ?? this.addedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (dishId.present) {
      map['dish_id'] = Variable<int>(dishId.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (price.present) {
      map['price'] = Variable<int>(price.value);
    }
    if (imageUrl.present) {
      map['image_url'] = Variable<String>(imageUrl.value);
    }
    if (category.present) {
      map['category'] = Variable<String>(category.value);
    }
    if (addedAt.present) {
      map['added_at'] = Variable<DateTime>(addedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('FavoriteDishesCompanion(')
          ..write('dishId: $dishId, ')
          ..write('title: $title, ')
          ..write('price: $price, ')
          ..write('imageUrl: $imageUrl, ')
          ..write('category: $category, ')
          ..write('addedAt: $addedAt')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $FavoriteDishesTable favoriteDishes = $FavoriteDishesTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [favoriteDishes];
}

typedef $$FavoriteDishesTableCreateCompanionBuilder =
    FavoriteDishesCompanion Function({
      Value<int> dishId,
      required String title,
      required int price,
      required String imageUrl,
      required String category,
      Value<DateTime> addedAt,
    });
typedef $$FavoriteDishesTableUpdateCompanionBuilder =
    FavoriteDishesCompanion Function({
      Value<int> dishId,
      Value<String> title,
      Value<int> price,
      Value<String> imageUrl,
      Value<String> category,
      Value<DateTime> addedAt,
    });

class $$FavoriteDishesTableFilterComposer
    extends Composer<_$AppDatabase, $FavoriteDishesTable> {
  $$FavoriteDishesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get dishId => $composableBuilder(
    column: $table.dishId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get price => $composableBuilder(
    column: $table.price,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get imageUrl => $composableBuilder(
    column: $table.imageUrl,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get addedAt => $composableBuilder(
    column: $table.addedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$FavoriteDishesTableOrderingComposer
    extends Composer<_$AppDatabase, $FavoriteDishesTable> {
  $$FavoriteDishesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get dishId => $composableBuilder(
    column: $table.dishId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get price => $composableBuilder(
    column: $table.price,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get imageUrl => $composableBuilder(
    column: $table.imageUrl,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get addedAt => $composableBuilder(
    column: $table.addedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$FavoriteDishesTableAnnotationComposer
    extends Composer<_$AppDatabase, $FavoriteDishesTable> {
  $$FavoriteDishesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get dishId =>
      $composableBuilder(column: $table.dishId, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<int> get price =>
      $composableBuilder(column: $table.price, builder: (column) => column);

  GeneratedColumn<String> get imageUrl =>
      $composableBuilder(column: $table.imageUrl, builder: (column) => column);

  GeneratedColumn<String> get category =>
      $composableBuilder(column: $table.category, builder: (column) => column);

  GeneratedColumn<DateTime> get addedAt =>
      $composableBuilder(column: $table.addedAt, builder: (column) => column);
}

class $$FavoriteDishesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $FavoriteDishesTable,
          FavoriteDishRow,
          $$FavoriteDishesTableFilterComposer,
          $$FavoriteDishesTableOrderingComposer,
          $$FavoriteDishesTableAnnotationComposer,
          $$FavoriteDishesTableCreateCompanionBuilder,
          $$FavoriteDishesTableUpdateCompanionBuilder,
          (
            FavoriteDishRow,
            BaseReferences<
              _$AppDatabase,
              $FavoriteDishesTable,
              FavoriteDishRow
            >,
          ),
          FavoriteDishRow,
          PrefetchHooks Function()
        > {
  $$FavoriteDishesTableTableManager(
    _$AppDatabase db,
    $FavoriteDishesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$FavoriteDishesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$FavoriteDishesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$FavoriteDishesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> dishId = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<int> price = const Value.absent(),
                Value<String> imageUrl = const Value.absent(),
                Value<String> category = const Value.absent(),
                Value<DateTime> addedAt = const Value.absent(),
              }) => FavoriteDishesCompanion(
                dishId: dishId,
                title: title,
                price: price,
                imageUrl: imageUrl,
                category: category,
                addedAt: addedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> dishId = const Value.absent(),
                required String title,
                required int price,
                required String imageUrl,
                required String category,
                Value<DateTime> addedAt = const Value.absent(),
              }) => FavoriteDishesCompanion.insert(
                dishId: dishId,
                title: title,
                price: price,
                imageUrl: imageUrl,
                category: category,
                addedAt: addedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$FavoriteDishesTable, FavoriteDishRow>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $FavoriteDishesTable,
                    FavoriteDishRow
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$FavoriteDishesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $FavoriteDishesTable,
      FavoriteDishRow,
      $$FavoriteDishesTableFilterComposer,
      $$FavoriteDishesTableOrderingComposer,
      $$FavoriteDishesTableAnnotationComposer,
      $$FavoriteDishesTableCreateCompanionBuilder,
      $$FavoriteDishesTableUpdateCompanionBuilder,
      (
        FavoriteDishRow,
        BaseReferences<_$AppDatabase, $FavoriteDishesTable, FavoriteDishRow>,
      ),
      FavoriteDishRow,
      PrefetchHooks Function()
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$FavoriteDishesTableTableManager get favoriteDishes =>
      $$FavoriteDishesTableTableManager(_db, _db.favoriteDishes);
}
