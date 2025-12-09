import '../repositories/favorites_repository.dart';

class RemoveFavoriteUseCase {
  final FavoritesRepository repository;

  RemoveFavoriteUseCase(this.repository);

  Future<void> call(int characterId) async {
    await repository.removeFavorite(characterId);
  }
}

