import 'package:flutter/foundation.dart';
import '../../domain/entities/character_entity.dart';
import '../../domain/usecases/get_favorites_usecase.dart';
import '../../domain/usecases/toggle_favorite_usecase.dart';
import '../../domain/usecases/remove_favorite_usecase.dart';
import '../../domain/usecases/is_favorite_usecase.dart';
import '../../domain/repositories/favorites_repository.dart';

enum SortOption { name, status, species }

class FavoritesProvider with ChangeNotifier {
  final GetFavoritesUseCase getFavoritesUseCase;
  final ToggleFavoriteUseCase toggleFavoriteUseCase;
  final RemoveFavoriteUseCase removeFavoriteUseCase;
  final IsFavoriteUseCase isFavoriteUseCase;
  final FavoritesRepository favoritesRepository;

  SortOption _sortOption = SortOption.name;
  List<CharacterEntity> _favorites = [];

  FavoritesProvider({
    required this.getFavoritesUseCase,
    required this.toggleFavoriteUseCase,
    required this.removeFavoriteUseCase,
    required this.isFavoriteUseCase,
    required this.favoritesRepository,
  });

  List<CharacterEntity> get favorites {
    final sorted = List<CharacterEntity>.from(_favorites);
    switch (_sortOption) {
      case SortOption.name:
        sorted.sort((a, b) => a.name.compareTo(b.name));
        break;
      case SortOption.status:
        sorted.sort((a, b) => a.status.compareTo(b.status));
        break;
      case SortOption.species:
        sorted.sort((a, b) => a.species.compareTo(b.species));
        break;
    }
    return sorted;
  }

  SortOption get sortOption => _sortOption;

  Future<void> init() async {
    _loadFavorites();
    favoritesRepository.watchFavorites().listen((_) {
      _loadFavorites();
    });
  }

  Future<void> _loadFavorites() async {
    _favorites = await getFavoritesUseCase();
    notifyListeners();
  }

  Future<bool> isFavorite(int characterId) async {
    return await isFavoriteUseCase(characterId);
  }

  Future<void> toggleFavorite(CharacterEntity character) async {
    await toggleFavoriteUseCase(character);
    await _loadFavorites();
  }

  Future<void> removeFavorite(int characterId) async {
    await removeFavoriteUseCase(characterId);
    await _loadFavorites();
  }

  void setSortOption(SortOption option) {
    _sortOption = option;
    notifyListeners();
  }
}

