import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class Result extends StatelessWidget {
  const Result(
    this.question, {
    super.key,
    required this.selectedAnswer,
    required this.correctAnswer,
    required this.questionNumber,
  });
  final String question;
  final String selectedAnswer;
  final String correctAnswer;
  final String questionNumber;

  @override
  Widget build(ctx) {
    final isCorrect = correctAnswer == selectedAnswer;

    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: SizedBox(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: 8,
          children: [
            Container(
              width: 40,
              height: 40,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: isCorrect ? Colors.blue : Colors.pinkAccent,
                borderRadius: BorderRadius.circular(100),
              ),
              child: Text(
                questionNumber,
                style: const TextStyle(
                  color: Colors.black,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    question,
                    style: GoogleFonts.lato(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                    ),
                    textAlign: TextAlign.left,
                  ),
                  Text(
                    selectedAnswer,
                    style: GoogleFonts.lato(
                      color: isCorrect
                          ? Colors.blue
                          : Colors.red,
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  Text(
                    correctAnswer,
                    style: GoogleFonts.lato(
                      color: const Color.fromARGB(255, 35, 3, 121),
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
