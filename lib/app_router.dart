import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hogwarts/data/api/all_characters.dart';
import 'package:hogwarts/data/models/character.dart';
import 'package:hogwarts/data/repos/all_character_repo.dart';
import 'package:hogwarts/logic/cubit/all_characters_cubit.dart';
import 'package:hogwarts/ui/screens/character_details.dart';
import 'package:hogwarts/ui/screens/home.dart';

class AppRouter {
  static const String home = '/';
  static const String characterDetails = '/characterDetails';
  late AllCharacterRepo charactersRepository;
  late AllCharactersCubit charactersCubit;

  AppRouter() {
    charactersRepository = AllCharacterRepo(
      allCharactersApiProvider: AllCharactersApiProvider(),
    );
    charactersCubit = AllCharactersCubit(charactersRepository);
  }

  Route? onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case home:
        return MaterialPageRoute(
          builder:
              (_) => BlocProvider(
                create: (BuildContext context) => charactersCubit,
                child: const HomeScreen(),
              ),
        );
      case characterDetails:
        final character = settings.arguments as Character;
        return MaterialPageRoute(
          builder: (_) => CharacterDetails(character: character),
        ); // Replace with your character details screen widget
      default:
        return null; // Handle unknown routes
    }
  }
}
