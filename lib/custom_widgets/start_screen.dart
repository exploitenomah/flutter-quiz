import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class StartScreen extends StatelessWidget {
  const StartScreen(this.start, {super.key});

  final void Function() start;

  @override
  Widget build(ctx) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Image.asset("assets/images/dice-1.png", width: 150),
          SizedBox(height: 80),
          Text(
            "Learn Flutter The Fun Way",
            style: GoogleFonts.lato(
              color: const Color.fromARGB(255, 229, 213, 255),
              fontSize: 28,
            ),
          ),
          SizedBox(height: 30),
          OutlinedButton.icon(
            onPressed: () => start(),
            style: OutlinedButton.styleFrom(foregroundColor: Colors.white),
            icon: Icon(Icons.arrow_right_alt),
            label: Text("Start"),
          ),
        ],
      ),
    );
  }
}
