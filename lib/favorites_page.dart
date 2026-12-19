import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'favorite_repository.dart';
import 'dish.dart';
import 'favorites_view_model.dart';
import 'app_drawer.dart';

@RoutePage()
class FavoritesPage extends StatelessWidget {
  const FavoritesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => FavoritesViewModel(
        context.read<DriftFavoriteRepository>(),
      ),
      child: const _FavoritesView(),
    );
  }
}

class _FavoritesView extends StatelessWidget {
  const _FavoritesView();

  @override
  Widget build(BuildContext context) {
    final viewModel = context.watch<FavoritesViewModel>();

    return Scaffold(
      appBar: AppBar(title: const Text('Избранное')),
      drawer: const AppDrawer(),
      body: StreamBuilder<List<Dish>>(
        stream: viewModel.favorites,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }

          final dishes = snapshot.data ?? [];

          if (dishes.isEmpty) {
            return const Center(
              child: Text('Избранное пока пустое'),
            );
          }

          return ListView.builder(
            itemCount: dishes.length,
            itemBuilder: (context, index) {
              final dish = dishes[index];

              return Card(
                child: ListTile(
                  leading: Image.network(
                    dish.image,
                    width: 60,
                    height: 60,
                    fit: BoxFit.cover,
                    errorBuilder: (_, _, _) =>
                        const Icon(Icons.restaurant),
                  ),
                  title: Text(dish.name),
                  subtitle: Text('${dish.price} сом'),
                  trailing: IconButton(
                    icon: const Icon(Icons.delete),
                    onPressed: () => viewModel.delete(dish),
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}