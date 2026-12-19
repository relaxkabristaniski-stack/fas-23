import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'dish_repository.dart';
import 'favorite_repository.dart';
import 'catalog_view_model.dart';
import 'app_drawer.dart';
import 'dish_card.dart';

@RoutePage()
class CatalogPage extends StatelessWidget {
  const CatalogPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => CatalogViewModel(
        StaticDishRepository(),
        context.read<DriftFavoriteRepository>(),
      ),
      child: const _CatalogView(),
    );
  }
}

class _CatalogView extends StatelessWidget {
  const _CatalogView();

  @override
  Widget build(BuildContext context) {
    final dishes = context.watch<CatalogViewModel>().dishes;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Каталог блюд'),
      ),
      drawer: const AppDrawer(),
      body: GridView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: dishes.length,
        gridDelegate:
            const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
          childAspectRatio: 0.75,
        ),
        itemBuilder: (context, index) {
          final dish = dishes[index];

          return DishCard(
            dish: dish,
            onTap: () async {
              final save = await showDialog<bool>(
                context: context,
                builder: (dialogContext) => AlertDialog(
                  title: const Text('Избранное'),
                  content: Text(
                    'Добавить ${dish.name} в избранное?',
                  ),
                  actions: [
                    TextButton(
                      onPressed: () =>
                          Navigator.pop(dialogContext, false),
                      child: const Text('Отменить'),
                    ),
                    FilledButton(
                      onPressed: () =>
                          Navigator.pop(dialogContext, true),
                      child: const Text('Сохранить'),
                    ),
                  ],
                ),
              );

              if (save == true && context.mounted) {
                await context
                    .read<CatalogViewModel>()
                    .addFavorite(dish);

                if (context.mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text('${dish.name} добавлено!'),
                    ),
                  );
                }
              }
            },
          );
        },
      ),
    );
  }
}