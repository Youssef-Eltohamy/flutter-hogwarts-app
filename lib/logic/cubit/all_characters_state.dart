part of 'all_characters_cubit.dart';

@immutable
sealed class AllCharactersState {}

final class AllCharactersInitial extends AllCharactersState {}

final class AllCharactersLoaded extends AllCharactersState {
  final List<Character> characters;

  AllCharactersLoaded(this.characters);
}

final class AllSpellsLoaded extends AllCharactersState {
  final List<Spell> spells;

  AllSpellsLoaded(this.spells);
}
