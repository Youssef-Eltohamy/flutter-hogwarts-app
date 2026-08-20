import 'package:flutter/material.dart';
import 'package:hogwarts/data/models/character.dart';

class BuildSliverAppBar extends StatelessWidget {
  const BuildSliverAppBar({super.key, required this.character});

  final Character character;

  @override
  Widget build(BuildContext context) {
    return SliverAppBar(
      expandedHeight: 600,
      pinned: true,
      stretch: true,
      flexibleSpace: FlexibleSpaceBar(
        centerTitle: true,
        title: Text(
          character.name!,
          style: const TextStyle(
            fontFamily: "HarryPotter",
            fontSize: 30,
            color: Color(0xffE1E8EB),
          ),
        ),
        background: Hero(
          tag: character.id!,
          child: Image.network(
            character.image?.isNotEmpty == true
                ? character.image!
                : "https://cdn.head-fi.org/assets/classifieds/hf-classifieds_no-image-available_2.jpg",
            fit: BoxFit.cover,
          ),
        ),
      ),

      backgroundColor: Colors.transparent,
    );
  }
}
