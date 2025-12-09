import '../entities/character_entity.dart';
import '../repositories/favorites_repository.dart';

class GetFavoritesUseCase {
  final FavoritesRepository repository;

  GetFavoritesUseCase(this.repository);

  Future<List<CharacterEntity>> call() async {
    return await repository.getFavorites();
  }
}

