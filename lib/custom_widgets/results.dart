import 'package:flutter/material.dart';
import 'package:flutter_quiz/custom_widgets/Result.dart';
import 'package:flutter_quiz/data/questions.dart';
import 'package:google_fonts/google_fonts.dart';

class Results extends StatelessWidget {
  const Results(this.restart, {super.key, required this.answers});

  final void Function() restart;
  final Map<int, String> answers;

  @override
  Widget build(ctx) {
    var totalNumOfQuestions = questions.length;
    var numOfCorrectAnswers = 0;
    for (var i = 0; i < questions.length; i++) {
      if (questions[i].options[0] == answers[i]) {
        numOfCorrectAnswers++;
      }
    }

    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Center(
        widthFactor: double.infinity,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'You answered $numOfCorrectAnswers out of $totalNumOfQuestions questions correctly!',
              style: GoogleFonts.lato(
                color: const Color.fromARGB(255, 193, 115, 245),
                fontSize: 24,
                fontWeight: FontWeight.w800,
              ),
            ),
            ...questions.asMap().entries.map(
              (entry) => Result(
                entry.value.question,
                questionNumber: (entry.key + 1).toString(),
                selectedAnswer: answers[entry.key.toInt()]!,
                correctAnswer: entry.value.options[0],
              ),
            ),
            SizedBox(height: 20),
            ElevatedButton.icon(
              onPressed: () => restart(),
              style: OutlinedButton.styleFrom(
                foregroundColor: Colors.white,
                backgroundColor: Colors.transparent,
              ),
              label: Text("Restart"),
              icon: Icon(Icons.restart_alt_sharp),
            ),
          ],
        ),
      ),
    );
  }
}
