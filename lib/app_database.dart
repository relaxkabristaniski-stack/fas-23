import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';

part 'app_database.g.dart';

class FavoriteDishes extends Table {
  IntColumn get dishId => integer()();
  TextColumn get name => text()();
  IntColumn get price => integer()();
  TextColumn get image => text()();

  @override
  Set<Column> get primaryKey => {dishId};
}

@DriftDatabase(tables: [FavoriteDishes])
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(driftDatabase(name: 'dishes'));

  @override
  int get schemaVersion => 1;
}