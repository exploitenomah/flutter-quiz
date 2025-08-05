import 'package:flutter/material.dart';
import 'package:flutter_quiz/custom_widgets/question.dart';
import 'package:flutter_quiz/custom_widgets/results.dart';
import 'package:flutter_quiz/data/questions.dart';

class Questions extends StatefulWidget {
  const Questions(this.goToHome, {super.key});

  final void Function() goToHome;

  @override
  State createState() {
    return _Questions();
  }
}

class _Questions extends State<Questions> {
  var currentQuestion = 0;
  Map<int, String> answers = {};
  var isFinishedQuiz = false;

  void moveToNextQuestion() {
    setState(() {
      currentQuestion++;
    });
  }

  void answerCurrentQuestion(String answer) {
    setState(() {
      answers.putIfAbsent(currentQuestion, () => answer);
    });
  }

  void onAnswer(String answer) {
    answerCurrentQuestion(answer);
    if (currentQuestion < questions.length - 1) {
      moveToNextQuestion();
    } else {
      setState(() {
        isFinishedQuiz = true;
      });
    }
  }

  @override
  Widget build(ctx) {
    if (isFinishedQuiz) {
      return Results(widget.goToHome, answers: answers,);
    }
    return QuizQuestion(
      questions[currentQuestion].question,
      questions[currentQuestion].getShuffledOptions(),
      onAnswer: onAnswer,
    );
  }
}
