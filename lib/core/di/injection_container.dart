import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
import 'package:hive_flutter/hive_flutter.dart';
import '../../modules/characters/data/datasources/characters_remote_datasource.dart';
import '../../modules/characters/data/datasources/favorites_local_datasource.dart';
import '../../modules/characters/data/models/character_adapter.dart';
import '../../modules/characters/data/repositories/characters_repository_impl.dart';
import '../../modules/characters/data/repositories/favorites_repository_impl.dart';
import '../../modules/characters/domain/repositories/characters_repository.dart';
import '../../modules/characters/domain/usecases/get_characters_usecase.dart';
import '../../modules/characters/domain/usecases/get_favorites_usecase.dart';
import '../../modules/characters/domain/usecases/toggle_favorite_usecase.dart';
import '../../modules/characters/domain/usecases/remove_favorite_usecase.dart';
import '../../modules/characters/domain/usecases/is_favorite_usecase.dart';
import '../../modules/characters/presentation/bloc/characters_bloc.dart';
import '../../modules/characters/presentation/providers/favorites_provider.dart';
import '../../modules/characters/presentation/providers/theme_provider.dart';

final getIt = GetIt.instance;

class InjectionContainer {
  static Future<void> init() async {
    await Hive.initFlutter();
    
    Hive.registerAdapter(CharacterAdapter());
    Hive.registerAdapter(LocationAdapter());
    
    getIt.registerLazySingleton<Dio>(
      () => Dio(
        BaseOptions(
          baseUrl: 'https://rickandmortyapi.com/api',
          connectTimeout: const Duration(seconds: 30),
          receiveTimeout: const Duration(seconds: 30),
        ),
      ),
    );

    getIt.registerLazySingleton<CharactersRemoteDataSource>(
      () => CharactersRemoteDataSourceImpl(dio: getIt<Dio>()),
    );

    getIt.registerLazySingleton<CharactersRepository>(
      () => CharactersRepositoryImpl(
        remoteDataSource: getIt<CharactersRemoteDataSource>(),
      ),
    );

    getIt.registerLazySingleton<GetCharactersUseCase>(
      () => GetCharactersUseCase(getIt<CharactersRepository>()),
    );
    
    final favoritesLocalDataSource = FavoritesLocalDataSourceImpl();
    await favoritesLocalDataSource.init();
    
    final favoritesRepository = FavoritesRepositoryImpl(favoritesLocalDataSource);
    
    getIt.registerLazySingleton<FavoritesLocalDataSource>(
      () => favoritesLocalDataSource,
    );
    
    getIt.registerLazySingleton<FavoritesRepositoryImpl>(
      () => favoritesRepository,
    );

    getIt.registerLazySingleton<GetFavoritesUseCase>(
      () => GetFavoritesUseCase(favoritesRepository),
    );
    
    getIt.registerLazySingleton<ToggleFavoriteUseCase>(
      () => ToggleFavoriteUseCase(favoritesRepository),
    );
    
    getIt.registerLazySingleton<RemoveFavoriteUseCase>(
      () => RemoveFavoriteUseCase(favoritesRepository),
    );
    
    getIt.registerLazySingleton<IsFavoriteUseCase>(
      () => IsFavoriteUseCase(favoritesRepository),
    );

    getIt.registerFactory<CharactersBloc>(
      () => CharactersBloc(getIt<GetCharactersUseCase>()),
    );

    getIt.registerLazySingleton<FavoritesProvider>(
      () {
        final provider = FavoritesProvider(
          getFavoritesUseCase: getIt<GetFavoritesUseCase>(),
          toggleFavoriteUseCase: getIt<ToggleFavoriteUseCase>(),
          removeFavoriteUseCase: getIt<RemoveFavoriteUseCase>(),
          isFavoriteUseCase: getIt<IsFavoriteUseCase>(),
          favoritesRepository: favoritesRepository,
        );
        provider.init();
        return provider;
      },
    );
    
    getIt.registerLazySingleton<ThemeProvider>(
      () => ThemeProvider(),
    );
  }
}

