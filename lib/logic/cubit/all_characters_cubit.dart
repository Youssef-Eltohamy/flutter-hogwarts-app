import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hogwarts/data/models/spell.dart';
import 'package:meta/meta.dart';

import 'package:hogwarts/data/models/character.dart';
import 'package:hogwarts/data/repos/all_character_repo.dart';

part 'all_characters_state.dart';

class AllCharactersCubit extends Cubit<AllCharactersState> {
  final AllCharacterRepo allCharacterRepo;
  List<Character> characters = [];
  List<Spell> spells = [];

  AllCharactersCubit(this.allCharacterRepo) : super(AllCharactersInitial());

  List<Character> fetchAllCharacters(String dataType) {
    allCharacterRepo.fetchAllCharacters(dataType).then((characters) {
      this.characters = characters as List<Character>;

      emit(AllCharactersLoaded(characters));
    });
    return characters;
  }

  Future<void> fetchLocalSpells(String path) async {
    emit(AllCharactersInitial());

    try {
      final jsonString = await rootBundle.loadString(path);
      final List<dynamic> jsonList = jsonDecode(jsonString);
      final List<Spell> spells =
          jsonList.map((e) => Spell.fromJson(e)).toList();

      emit(AllSpellsLoaded(spells));
    } catch (e) {
      print("Failed to load local spells: $e");
    }
  }
}
