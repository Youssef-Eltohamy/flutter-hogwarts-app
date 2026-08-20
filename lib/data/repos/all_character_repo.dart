import 'package:hogwarts/data/api/all_characters.dart';
import 'package:hogwarts/data/models/character.dart';

class AllCharacterRepo {
  final AllCharactersApiProvider allCharactersApiProvider;

  AllCharacterRepo({required this.allCharactersApiProvider});

  Future<List<dynamic>> fetchAllCharacters(dataType) async {
    final allCharacters = await allCharactersApiProvider.fetchAllCharacters(
      dataType,
    );
    return allCharacters
        .map((character) => Character.fromJson(character))
        .toList();
  }
}
