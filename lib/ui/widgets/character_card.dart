import 'package:flutter/material.dart';
import 'package:hogwarts/data/models/character.dart';

class CharacterCard extends StatelessWidget {
  final Character character;
  const CharacterCard({super.key, required this.character});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsetsDirectional.fromSTEB(8, 8, 8, 8),
      padding: const EdgeInsetsDirectional.all(4),
      decoration: BoxDecoration(
        color: Color(0xffE1E8EB),
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.7),
            spreadRadius: 2,
            blurRadius: 5,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: InkWell(
        onTap: () {
          Navigator.pushNamed(
            context,
            '/characterDetails',
            arguments: character,
          );
        },
        child: GridTile(
          footer: ClipRRect(
            borderRadius: const BorderRadius.only(
              bottomLeft: Radius.circular(8),
              bottomRight: Radius.circular(8),
            ),
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
              color: const Color.fromARGB(180, 0, 0, 0),
              alignment: Alignment.bottomCenter,
              child: Text(
                '${character.name}',
                style: const TextStyle(
                  fontFamily: "HarryPotter",
                  // height: 1.3,
                  fontSize: 24,
                  color: Color(0xffE1E8EB),
                  // fontWeight: FontWeight.bold,
                ),
                overflow: TextOverflow.ellipsis,
                maxLines: 2,
                textAlign: TextAlign.center,
              ),
            ),
          ),
          child: Hero(
            tag: character.id!,
            child: Container(
              color: Color(0xffE1E8EB),
              child:
                  character.image != ''
                      ? ClipRRect(
                        borderRadius: BorderRadius.circular(15),
                        child: FadeInImage.assetNetwork(
                          width: double.infinity,
                          height: double.infinity,
                          placeholder: 'images/Hogwarts-Logo.jpg',
                          image: character.image!,
                          fit: BoxFit.cover,
                        ),
                      )
                      : Image.asset(
                        'images/Hogwarts-Logo.jpg',
                        fit: BoxFit.cover,
                      ),
            ),
          ),
        ),
      ),
    );
  }
}
