import 'package:flutter/material.dart';

class BackgroundImagelayer extends StatelessWidget {
  final Widget child;

  const BackgroundImagelayer({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Container(
          decoration: const BoxDecoration(
            image: DecorationImage(
              image: AssetImage('images/background.jpg'),
              fit: BoxFit.cover,
            ),
          ),
        ),

        Container(color: Colors.black.withOpacity(0.2)),

        child,
      ],
    );
  }
}
