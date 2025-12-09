import 'package:dio/dio.dart';
import '../models/character_model.dart';

abstract class CharactersRemoteDataSource {
  Future<CharacterResponseModel> getCharacters();
}

class CharactersRemoteDataSourceImpl implements CharactersRemoteDataSource {
  final Dio dio;
  
  static const String baseUrl = 'https://rickandmortyapi.com/api';
  static const String charactersEndpoint = '/character';

  CharactersRemoteDataSourceImpl({required this.dio});

  @override
  Future<CharacterResponseModel> getCharacters() async {
    try {
      final List<CharacterModel> allCharacters = [];
      int currentPage = 1;
      int? totalPages;
      
      while (totalPages == null || currentPage <= totalPages) {
        final response = await dio.get(
          '$baseUrl$charactersEndpoint',
          queryParameters: {'page': currentPage},
        );

        if (response.statusCode == 200) {
          final jsonData = response.data as Map<String, dynamic>;
          final pageResponse = CharacterResponseModel.fromJson(jsonData);
          
          allCharacters.addAll(pageResponse.results);
          
          totalPages ??= pageResponse.info.pages;
          
          if (pageResponse.info.next == null) {
            break;
          }
          
          currentPage++;
        } else {
          throw Exception('Failed to load characters: ${response.statusCode}');
        }
      }
      
      return CharacterResponseModel(
        info: InfoModel(
          count: allCharacters.length,
          pages: totalPages,
          next: null,
          prev: null,
        ),
        results: allCharacters,
      );
    } catch (e) {
      throw Exception('Error fetching characters: $e');
    }
  }
}

