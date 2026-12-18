import 'package:auto_route/auto_route.dart';

import '../../ui/catalog/catalog_screen.dart';
import '../../ui/favorites/favorites_screen.dart';

part 'app_router.gr.dart';

/// Типобезопасная навигация: маршруты CatalogRoute и FavoritesRoute
/// генерируются build_runner'ом.
@AutoRouterConfig(replaceInRouteName: 'Screen,Route')
class AppRouter extends RootStackRouter {
  @override
  List<AutoRoute> get routes => [
    AutoRoute(page: CatalogRoute.page, initial: true),
    AutoRoute(page: FavoritesRoute.page),
  ];
}
