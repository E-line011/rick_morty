import '../repositories/favorites_repository.dart';

class IsFavoriteUseCase {
  final FavoritesRepository repository;

  IsFavoriteUseCase(this.repository);

  Future<bool> call(int characterId) async {
    return await repository.isFavorite(characterId);
  }
}

