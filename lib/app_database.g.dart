// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $FavoriteDishesTable extends FavoriteDishes
    with TableInfo<$FavoriteDishesTable, FavoriteDishe> {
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
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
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
  static const VerificationMeta _imageMeta = const VerificationMeta('image');
  @override
  late final GeneratedColumn<String> image = GeneratedColumn<String>(
    'image',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [dishId, name, price, image];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'favorite_dishes';
  @override
  VerificationContext validateIntegrity(
    Insertable<FavoriteDishe> instance, {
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
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('price')) {
      context.handle(
        _priceMeta,
        price.isAcceptableOrUnknown(data['price']!, _priceMeta),
      );
    } else if (isInserting) {
      context.missing(_priceMeta);
    }
    if (data.containsKey('image')) {
      context.handle(
        _imageMeta,
        image.isAcceptableOrUnknown(data['image']!, _imageMeta),
      );
    } else if (isInserting) {
      context.missing(_imageMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {dishId};
  @override
  FavoriteDishe map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return FavoriteDishe(
      dishId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}dish_id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      price: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}price'],
      )!,
      image: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}image'],
      )!,
    );
  }

  @override
  $FavoriteDishesTable createAlias(String alias) {
    return $FavoriteDishesTable(attachedDatabase, alias);
  }
}

class FavoriteDishe extends DataClass implements Insertable<FavoriteDishe> {
  final int dishId;
  final String name;
  final int price;
  final String image;
  const FavoriteDishe({
    required this.dishId,
    required this.name,
    required this.price,
    required this.image,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['dish_id'] = Variable<int>(dishId);
    map['name'] = Variable<String>(name);
    map['price'] = Variable<int>(price);
    map['image'] = Variable<String>(image);
    return map;
  }

  FavoriteDishesCompanion toCompanion(bool nullToAbsent) {
    return FavoriteDishesCompanion(
      dishId: Value(dishId),
      name: Value(name),
      price: Value(price),
      image: Value(image),
    );
  }

  factory FavoriteDishe.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return FavoriteDishe(
      dishId: serializer.fromJson<int>(json['dishId']),
      name: serializer.fromJson<String>(json['name']),
      price: serializer.fromJson<int>(json['price']),
      image: serializer.fromJson<String>(json['image']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'dishId': serializer.toJson<int>(dishId),
      'name': serializer.toJson<String>(name),
      'price': serializer.toJson<int>(price),
      'image': serializer.toJson<String>(image),
    };
  }

  FavoriteDishe copyWith({
    int? dishId,
    String? name,
    int? price,
    String? image,
  }) => FavoriteDishe(
    dishId: dishId ?? this.dishId,
    name: name ?? this.name,
    price: price ?? this.price,
    image: image ?? this.image,
  );
  FavoriteDishe copyWithCompanion(FavoriteDishesCompanion data) {
    return FavoriteDishe(
      dishId: data.dishId.present ? data.dishId.value : this.dishId,
      name: data.name.present ? data.name.value : this.name,
      price: data.price.present ? data.price.value : this.price,
      image: data.image.present ? data.image.value : this.image,
    );
  }

  @override
  String toString() {
    return (StringBuffer('FavoriteDishe(')
          ..write('dishId: $dishId, ')
          ..write('name: $name, ')
          ..write('price: $price, ')
          ..write('image: $image')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(dishId, name, price, image);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is FavoriteDishe &&
          other.dishId == this.dishId &&
          other.name == this.name &&
          other.price == this.price &&
          other.image == this.image);
}

class FavoriteDishesCompanion extends UpdateCompanion<FavoriteDishe> {
  final Value<int> dishId;
  final Value<String> name;
  final Value<int> price;
  final Value<String> image;
  const FavoriteDishesCompanion({
    this.dishId = const Value.absent(),
    this.name = const Value.absent(),
    this.price = const Value.absent(),
    this.image = const Value.absent(),
  });
  FavoriteDishesCompanion.insert({
    this.dishId = const Value.absent(),
    required String name,
    required int price,
    required String image,
  }) : name = Value(name),
       price = Value(price),
       image = Value(image);
  static Insertable<FavoriteDishe> custom({
    Expression<int>? dishId,
    Expression<String>? name,
    Expression<int>? price,
    Expression<String>? image,
  }) {
    return RawValuesInsertable({
      if (dishId != null) 'dish_id': dishId,
      if (name != null) 'name': name,
      if (price != null) 'price': price,
      if (image != null) 'image': image,
    });
  }

  FavoriteDishesCompanion copyWith({
    Value<int>? dishId,
    Value<String>? name,
    Value<int>? price,
    Value<String>? image,
  }) {
    return FavoriteDishesCompanion(
      dishId: dishId ?? this.dishId,
      name: name ?? this.name,
      price: price ?? this.price,
      image: image ?? this.image,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (dishId.present) {
      map['dish_id'] = Variable<int>(dishId.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (price.present) {
      map['price'] = Variable<int>(price.value);
    }
    if (image.present) {
      map['image'] = Variable<String>(image.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('FavoriteDishesCompanion(')
          ..write('dishId: $dishId, ')
          ..write('name: $name, ')
          ..write('price: $price, ')
          ..write('image: $image')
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
      required String name,
      required int price,
      required String image,
    });
typedef $$FavoriteDishesTableUpdateCompanionBuilder =
    FavoriteDishesCompanion Function({
      Value<int> dishId,
      Value<String> name,
      Value<int> price,
      Value<String> image,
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

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get price => $composableBuilder(
    column: $table.price,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get image => $composableBuilder(
    column: $table.image,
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

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get price => $composableBuilder(
    column: $table.price,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get image => $composableBuilder(
    column: $table.image,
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

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<int> get price =>
      $composableBuilder(column: $table.price, builder: (column) => column);

  GeneratedColumn<String> get image =>
      $composableBuilder(column: $table.image, builder: (column) => column);
}

class $$FavoriteDishesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $FavoriteDishesTable,
          FavoriteDishe,
          $$FavoriteDishesTableFilterComposer,
          $$FavoriteDishesTableOrderingComposer,
          $$FavoriteDishesTableAnnotationComposer,
          $$FavoriteDishesTableCreateCompanionBuilder,
          $$FavoriteDishesTableUpdateCompanionBuilder,
          (
            FavoriteDishe,
            BaseReferences<_$AppDatabase, $FavoriteDishesTable, FavoriteDishe>,
          ),
          FavoriteDishe,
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
                Value<String> name = const Value.absent(),
                Value<int> price = const Value.absent(),
                Value<String> image = const Value.absent(),
              }) => FavoriteDishesCompanion(
                dishId: dishId,
                name: name,
                price: price,
                image: image,
              ),
          createCompanionCallback:
              ({
                Value<int> dishId = const Value.absent(),
                required String name,
                required int price,
                required String image,
              }) => FavoriteDishesCompanion.insert(
                dishId: dishId,
                name: name,
                price: price,
                image: image,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$FavoriteDishesTable, FavoriteDishe>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $FavoriteDishesTable,
                    FavoriteDishe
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
      FavoriteDishe,
      $$FavoriteDishesTableFilterComposer,
      $$FavoriteDishesTableOrderingComposer,
      $$FavoriteDishesTableAnnotationComposer,
      $$FavoriteDishesTableCreateCompanionBuilder,
      $$FavoriteDishesTableUpdateCompanionBuilder,
      (
        FavoriteDishe,
        BaseReferences<_$AppDatabase, $FavoriteDishesTable, FavoriteDishe>,
      ),
      FavoriteDishe,
      PrefetchHooks Function()
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$FavoriteDishesTableTableManager get favoriteDishes =>
      $$FavoriteDishesTableTableManager(_db, _db.favoriteDishes);
}
