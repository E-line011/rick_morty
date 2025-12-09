import 'package:flutter/foundation.dart';
import '../../domain/entities/character_entity.dart';
import '../../domain/usecases/get_characters_usecase.dart';

class CharactersProvider with ChangeNotifier {
  final GetCharactersUseCase getCharactersUseCase;

  CharactersProvider(this.getCharactersUseCase);

  List<CharacterEntity> _characters = [];
  bool _isLoading = false;
  String? _error;

  List<CharacterEntity> get characters => _characters;
  bool get isLoading => _isLoading;
  String? get error => _error;

  Future<void> loadCharacters({bool refresh = false}) async {
    if (_isLoading) return;

    if (refresh) {
      _characters = [];
    }

    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      final response = await getCharactersUseCase();
      _characters = response.results;
      _error = null;
    } catch (e) {
      _error = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> refresh() async {
    await loadCharacters(refresh: true);
  }
}

