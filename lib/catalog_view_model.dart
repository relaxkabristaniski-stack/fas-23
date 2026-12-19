import 'package:flutter/material.dart';

import 'dish_repository.dart';
import 'favorite_repository.dart';
import 'dish.dart';

class CatalogViewModel extends ChangeNotifier {
  final DishRepository dishRepository;
  final FavoriteRepository favoriteRepository;

  CatalogViewModel(this.dishRepository, this.favoriteRepository);

  List<Dish> get dishes => dishRepository.getDishes();

  Future<void> addFavorite(Dish dish) async {
    await favoriteRepository.add(dish);
  }
}