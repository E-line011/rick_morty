import '../entities/character_entity.dart';
import '../repositories/favorites_repository.dart';

class ToggleFavoriteUseCase {
  final FavoritesRepository repository;

  ToggleFavoriteUseCase(this.repository);

  Future<void> call(CharacterEntity character) async {
    await repository.toggleFavorite(character);
  }
}

