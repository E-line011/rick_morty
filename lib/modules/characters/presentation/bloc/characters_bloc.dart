import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/usecases/get_characters_usecase.dart';
import 'characters_event.dart';
import 'characters_state.dart';

class CharactersBloc extends Bloc<CharactersEvent, CharactersState> {
  final GetCharactersUseCase getCharactersUseCase;

  CharactersBloc(this.getCharactersUseCase) : super(const CharactersInitial()) {
    on<LoadCharactersEvent>(_onLoadCharacters);
    on<RefreshCharactersEvent>(_onRefreshCharacters);
  }

  Future<void> _onLoadCharacters(
    LoadCharactersEvent event,
    Emitter<CharactersState> emit,
  ) async {
    if (state is CharactersLoading && !event.refresh) {
      return;
    }

    emit(const CharactersLoading());

    try {
      final response = await getCharactersUseCase();
      emit(CharactersLoaded(response.results));
    } catch (e) {
      emit(CharactersError(e.toString()));
    }
  }

  Future<void> _onRefreshCharacters(
    RefreshCharactersEvent event,
    Emitter<CharactersState> emit,
  ) async {
    add(const LoadCharactersEvent(refresh: true));
  }
}

