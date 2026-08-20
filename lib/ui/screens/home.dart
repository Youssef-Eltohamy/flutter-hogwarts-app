import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hogwarts/data/models/character.dart';
import 'package:hogwarts/data/models/spell.dart';
import 'package:hogwarts/logic/cubit/all_characters_cubit.dart';
import 'package:hogwarts/ui/screens/characters_tab.dart';
import 'package:hogwarts/ui/widgets/background_image_layer.dart';
import 'package:hogwarts/ui/widgets/character_card.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late List<Character> allCharacters;

  late List<Spell> allSpellsList;

  final List<Map<String, String>> tabs = [
    {"title": "Characters", "endpoint": "/characters", "source": "remote"},
    {"title": "Staff", "endpoint": "/characters/staff", "source": "remote"},
    {
      "title": "Students",
      "endpoint": "/characters/students",
      "source": "remote",
    },
    {
      "title": "Gryffindor",
      "endpoint": "/characters/house/gryffindor",
      "source": "remote",
    },
    {
      "title": "Hufflepuff",
      "endpoint": "/characters/house/hufflepuff",
      "source": "remote",
    },
    {
      "title": "Ravenclaw",
      "endpoint": "/characters/house/ravenclaw",
      "source": "remote",
    },
    {
      "title": "Slytherin",
      "endpoint": "/characters/house/slytherin",
      "source": "remote",
    },
    {
      "title": "Spells",
      "endpoint": "assets/data/spells.json",
      "source": "local",
    },
  ];

  @override
  void initState() {
    super.initState();
    BlocProvider.of<AllCharactersCubit>(
      context,
    ).fetchAllCharacters("/characters");
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: tabs.length,
      child: Scaffold(
        appBar: AppBar(
          title: Image.asset('images/logo.png', fit: BoxFit.cover, height: 50),
          backgroundColor: const Color.fromARGB(255, 30, 30, 32),
          bottom: TabBar(
            unselectedLabelColor: Colors.white,
            labelColor: Colors.amber,
            physics: BouncingScrollPhysics(),
            isScrollable: true,
            indicatorColor: Colors.amber,
            labelStyle: TextStyle(fontFamily: "HarryPotter", fontSize: 20),
            tabs: tabs.map((tab) => Tab(text: tab['title'])).toList(),
          ),
        ),
        // body: buildBlocWidget(),
        body: TabBarView(
          children:
              tabs.map((tab) {
                return CharactersTab(
                  endpoint: tab['endpoint']!,
                  source: tab['source']!,
                );
              }).toList(),
        ),
      ),
    );
  }

  Widget buildBlocWidget() {
    return BlocBuilder<AllCharactersCubit, AllCharactersState>(
      builder: (context, state) {
        if (state is AllCharactersLoaded) {
          allCharacters = state.characters;
          return TabBarView(
            children: [
              buildCharacterList(allCharacters),
              buildCharacterList(allCharacters), // Staff – you can filter later
              buildCharacterList(allCharacters), // Students
              buildCharacterList(allCharacters), // Houses
              buildCharacterList(allCharacters), // Spells
            ],
          );
        } else {
          return showLoadingIndicator();
        }
      },
    );
  }

  Widget showLoadingIndicator() {
    return const Center(
      child: CircularProgressIndicator(color: Colors.amberAccent),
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
        shrinkWrap: true,
        physics: const BouncingScrollPhysics(),
        padding: EdgeInsets.zero,
        itemCount: characters.length,
        itemBuilder: (context, index) {
          return CharacterCard(character: characters[index]);
        },
      ),
    );
  }
}
