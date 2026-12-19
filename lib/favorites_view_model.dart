import 'package:flutter/material.dart';

import 'favorite_repository.dart';
import 'dish.dart';

class FavoritesViewModel extends ChangeNotifier {
  final FavoriteRepository repository;

  FavoritesViewModel(this.repository);

  Stream<List<Dish>> get favorites => repository.getFavorites();

  Future<void> delete(Dish dish) async {
    await repository.delete(dish.id);
  }
}