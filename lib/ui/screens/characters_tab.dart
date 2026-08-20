import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hogwarts/data/models/character.dart';
import 'package:hogwarts/data/models/spell.dart';
import 'package:hogwarts/logic/cubit/all_characters_cubit.dart';
import 'package:hogwarts/ui/widgets/background_image_layer.dart';
import 'package:hogwarts/ui/widgets/character_card.dart';
import 'package:hogwarts/ui/widgets/spell_card.dart';

class CharactersTab extends StatefulWidget {
  final String endpoint;
  final String source; // "remote" or "local"
  const CharactersTab({
    super.key,
    required this.endpoint,
    required this.source,
  });

  @override
  State<CharactersTab> createState() => _CharactersTabState();
}

class _CharactersTabState extends State<CharactersTab> {
  @override
  void initState() {
    super.initState();
    if (widget.source == "remote") {
      context.read<AllCharactersCubit>().fetchAllCharacters(widget.endpoint);
    } else if (widget.source == "local") {
      context.read<AllCharactersCubit>().fetchLocalSpells(widget.endpoint);
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AllCharactersCubit, AllCharactersState>(
      builder: (context, state) {
        if (state is AllCharactersLoaded) {
          return buildCharacterList(state.characters);
        } else if (state is AllSpellsLoaded) {
          return buildSpellList(state.spells);
        } else {
          return const Center(
            child: CircularProgressIndicator(color: Colors.amberAccent),
          );
        }
      },
    );
  }

  Widget buildCharacterList(List<Character> characters) {
    return BackgroundImagelayer(
      child: GridView.builder(
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          childAspectRatio: 2 / 3,
          crossAxisSpacing: 1,
          mainAxisSpacing: 1,
        ),
        itemCount: characters.length,
        itemBuilder: (context, index) {
          return CharacterCard(character: characters[index]);
        },
      ),
    );
  }

  Widget buildSpellList(List<Spell> spells) {
    return BackgroundImagelayer(
      child: ListView.builder(
        padding: const EdgeInsets.symmetric(vertical: 16),
        itemCount: spells.length,
        itemBuilder: (context, index) {
          return SpellCard(spell: spells[index]);
        },
      ),
    );
  }
}
