import 'package:flutter/material.dart';
import 'package:hogwarts/data/models/character.dart';

class BuildInfoSliverList extends StatelessWidget {
  const BuildInfoSliverList({super.key, required this.character});

  final Character character;

  @override
  Widget build(BuildContext context) {
    return SliverList(
      delegate: SliverChildListDelegate([
        Container(
          margin: const EdgeInsetsDirectional.fromSTEB(14, 14, 14, 14),
          padding: const EdgeInsetsDirectional.all(4),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              SizedBox(height: 10),
              spanCharacterInfoBuilder(
                "Alternate Names",
                character.alternateNames?.join(", "),
                235,
              ),
              spanCharacterInfoBuilder("Species", character.species, 305),
              spanCharacterInfoBuilder("Gender", character.gender, 310),
              spanCharacterInfoBuilder("House", character.house, 320),
              spanCharacterInfoBuilder(
                "Date of Birth",
                character.dateOfBirth,
                270,
              ),
              spanCharacterInfoBuilder(
                "Is Wizard",
                character.wizard == true ? "Yes" : "No",
                295,
              ),
              spanCharacterInfoBuilder("Ancestry", character.ancestry, 295),
              spanCharacterInfoBuilder(
                "Wand",
                character.wand != null
                    ? "${character.wand!.wood ?? 'Unknown'} | ${character.wand!.core ?? 'Unknown'} | ${character.wand!.length?.toString() ?? 'Unknown'}\""
                    : "Unknown",
                325,
              ),
              spanCharacterInfoBuilder("Patronus", character.patronus, 295),
              spanCharacterInfoBuilder(
                "Hogwarts Student",
                character.hogwartsStudent == true ? "Yes" : "No",
                225,
              ),
              spanCharacterInfoBuilder(
                "Hogwarts Staff",
                character.hogwartsStaff == true ? "Yes" : "No",
                245,
              ),
              spanCharacterInfoBuilder("Actor", character.actor, 325),
              spanCharacterInfoBuilder(
                "Alternate Actors",
                character.alternateActors != null
                    ? character.alternateActors!.isNotEmpty
                        ? character.alternateActors!.join(", ")
                        : "N/A"
                    : "N/A",

                235,
              ),
              spanCharacterInfoBuilder(
                "Alive",
                character.alive == true ? "Yes" : "No",
                330,
              ),
              SizedBox(height: 1000),
            ],
          ),
        ),
      ]),
    );
  }

  Widget spanCharacterInfoBuilder(String tag, String? info, double endIndent) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        writeCharacterInfo(tag, info),
        buildDivider(endIndent),
        SizedBox(height: 10),
      ],
    );
  }

  Widget writeCharacterInfo(String tag, String? info) {
    return RichText(
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
      text: TextSpan(
        text: "$tag: ",
        style: const TextStyle(
          // fontFamily: "HarryPotter",
          fontSize: 18,
          fontWeight: FontWeight.bold,
          color: Color(0xffE1E8EB),
        ),
        children: [
          TextSpan(
            text: info ?? "Unknown",
            style: const TextStyle(fontSize: 16, color: Color(0xffE1E8EB)),
          ),
        ],
      ),
    );
  }

  Widget buildDivider(double endIndent) {
    return Divider(
      height: 10,
      endIndent: endIndent,
      color: Color(0xffFFC107),
      thickness: 2,
    );
  }
}
