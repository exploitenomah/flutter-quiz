import 'package:flutter/material.dart';
import 'package:flutter_quiz/custom_widgets/answer_button.dart';
import 'package:google_fonts/google_fonts.dart';

class QuizQuestion extends StatelessWidget {
  const QuizQuestion(
    this.question,
    this.answers, {
    super.key,
    required this.onAnswer,
  });
  final String question;
  final List<String> answers;
  final void Function(String answer) onAnswer;

  @override
  Widget build(ctx) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: SizedBox(
        width: double.infinity,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              question,
              style: GoogleFonts.lato(color: Colors.white, fontSize: 24),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 20),
            ...answers.map((item) {
              return AnswerButton(item, () => onAnswer(item));
            }),
          ],
        ),
      ),
    );
  }
}
