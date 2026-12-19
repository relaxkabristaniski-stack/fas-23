import 'package:auto_route/auto_route.dart';

import 'catalog_page.dart';
import 'favorites_page.dart';

part 'app_router.gr.dart';

@AutoRouterConfig()
class AppRouter extends RootStackRouter {
  @override
  List<AutoRoute> get routes => [
    AutoRoute(page: CatalogRoute.page, initial: true),
    AutoRoute(page: FavoritesRoute.page),
  ];
}