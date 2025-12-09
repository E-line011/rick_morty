import 'package:go_router/go_router.dart';
import '../../modules/characters/presentation/screens/characters_screen.dart';
import '../../modules/characters/presentation/screens/favorites_screen.dart';
import '../../modules/characters/presentation/screens/home_screen.dart';

class AppRouter {
  static const String home = '/';
  static const String characters = '/characters';
  static const String favorites = '/favorites';

  static GoRouter getRouter() {
    return GoRouter(
      initialLocation: characters,
      routes: [
        ShellRoute(
          builder: (context, state, child) {
            return HomeScreen(child: child);
          },
          routes: [
            GoRoute(
              path: characters,
              name: 'characters',
              builder: (context, state) => const CharactersScreen(),
            ),
            GoRoute(
              path: favorites,
              name: 'favorites',
              builder: (context, state) => const FavoritesScreen(),
            ),
          ],
        ),
      ],
    );
  }
}

