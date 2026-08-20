import 'package:flutter/material.dart';
import 'package:hogwarts/data/models/character.dart';
import 'package:hogwarts/ui/widgets/background_image_layer.dart';
import 'package:hogwarts/ui/widgets/build_info_sliver_list.dart';
import 'package:hogwarts/ui/widgets/build_sliver_appbar.dart';

class CharacterDetails extends StatelessWidget {
  final Character character;
  const CharacterDetails({super.key, required this.character});

  @override
  Widget build(BuildContext context) {
    return Scaffold(body: BackgroundImagelayer(child: buildCharacterDetails()));
  }

  Widget buildCharacterDetails() {
    return CustomScrollView(
      slivers: [
        //img and name
        BuildSliverAppBar(character: character),
        //info
        BuildInfoSliverList(character: character),
      ],
    );
  }
}
