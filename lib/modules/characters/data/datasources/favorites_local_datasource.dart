import 'package:hive_flutter/hive_flutter.dart';
import '../models/character_model.dart';

abstract class FavoritesLocalDataSource {
  Future<void> init();
  Future<List<CharacterModel>> getFavorites();
  Future<bool> isFavorite(int characterId);
  Future<void> addFavorite(CharacterModel character);
  Future<void> removeFavorite(int characterId);
  Future<void> toggleFavorite(CharacterModel character);
  Stream<BoxEvent> watchFavorites();
}

class FavoritesLocalDataSourceImpl implements FavoritesLocalDataSource {
  static const String favoritesBoxName = 'favorites';
  late Box<CharacterModel> _favoritesBox;

  @override
  Future<void> init() async {
    _favoritesBox = await Hive.openBox<CharacterModel>(favoritesBoxName);
  }

  @override
  Future<List<CharacterModel>> getFavorites() async {
    return _favoritesBox.values.toList();
  }

  @override
  Future<bool> isFavorite(int characterId) async {
    return _favoritesBox.containsKey(characterId);
  }

  @override
  Future<void> addFavorite(CharacterModel character) async {
    await _favoritesBox.put(character.id, character);
  }

  @override
  Future<void> removeFavorite(int characterId) async {
    await _favoritesBox.delete(characterId);
  }

  @override
  Future<void> toggleFavorite(CharacterModel character) async {
    if (await isFavorite(character.id)) {
      await removeFavorite(character.id);
    } else {
      await addFavorite(character);
    }
  }

  @override
  Stream<BoxEvent> watchFavorites() {
    return _favoritesBox.watch();
  }
}

