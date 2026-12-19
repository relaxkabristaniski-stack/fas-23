import 'package:drift/drift.dart';

import 'dish.dart';
import 'app_database.dart';

abstract class FavoriteRepository {
  Stream<List<Dish>> getFavorites();
  Future<void> add(Dish dish);
  Future<void> delete(int id);
}

class DriftFavoriteRepository implements FavoriteRepository {
  final AppDatabase database;

  DriftFavoriteRepository(this.database);

  @override
  Stream<List<Dish>> getFavorites() {
    return database.select(database.favoriteDishes).watch().map(
      (rows) => rows.map((row) => Dish(
        id: row.dishId,
        name: row.name,
        price: row.price,
        image: row.image,
      )).toList(),
    );
  }

  @override
  Future<void> add(Dish dish) async {
    await database.into(database.favoriteDishes).insertOnConflictUpdate(
      FavoriteDishesCompanion.insert(
        dishId: Value(dish.id),
        name: dish.name,
        price: dish.price,
        image: dish.image,
      ),
    );
  }

  @override
  Future<void> delete(int id) async {
    await (database.delete(database.favoriteDishes)
      ..where((table) => table.dishId.equals(id))).go();
  }
}