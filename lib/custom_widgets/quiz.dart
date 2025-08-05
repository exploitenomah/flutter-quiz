import 'package:flutter/material.dart';
import 'package:flutter_quiz/custom_widgets/questions.dart';
import 'package:flutter_quiz/custom_widgets/start_screen.dart';

class Quiz extends StatefulWidget {
  const Quiz({super.key});
  @override
  State createState() {
    return _Quiz();
  }
}

class _Quiz extends State<Quiz> {
  String? activeScreen = "start";

  void switchScreen(String screen) {
    setState(() {
      activeScreen = screen;
    });
  }

  @override
  Widget build(ctx) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Container(
            constraints: BoxConstraints(
              minHeight: MediaQuery.of(context).size.height,
              maxWidth: MediaQuery.of(context).size.width,
            ),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topRight,
                end: Alignment.bottomRight,
                colors: [Colors.deepPurple, Colors.purple],
              ),
            ),
            child: activeScreen == "questions"
                ? Questions(() => switchScreen("start"))
                : StartScreen(() => switchScreen("questions")),
          ),
        ),
      ),
    );
  }
}
