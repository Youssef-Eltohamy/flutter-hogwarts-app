
import 'package:dio/dio.dart';


class AllCharactersApiProvider {
  final Dio _dio = Dio();
  final String _baseUrl = 'https://hp-api.onrender.com/api';
  /*
  https://hp-api.onrender.com/api/spells
  https://hp-api.onrender.com/api/characters
  https://hp-api.onrender.com/api/characters/students
  https://hp-api.onrender.com/api/characters/staff
  https://hp-api.onrender.com/api/characters/house/gryffindor
  https://hp-api.onrender.com/api/characters/house/hufflepuff
  https://hp-api.onrender.com/api/characters/house/slytherin
  https://hp-api.onrender.com/api/characters/house/ravenclaw

  */

  AllCharactersApiProvider();

  Future<List<dynamic>> fetchAllCharacters(dataType) async {
    try {
      final response = await _dio.get('$_baseUrl$dataType');
      if (response.statusCode == 200) {
        return response.data;
      } else {
        throw Exception(
          '================================Failed to load characters',
        );
      }
    } catch (e) {
      throw Exception(
        '================================Failed to load characters: $e',
      );
    }
  }
}
