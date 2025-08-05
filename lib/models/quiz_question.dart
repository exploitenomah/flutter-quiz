class QuizQuestion {
  QuizQuestion(this.question, this.options);

  final String question;
  final List<String> options;

  List<String> getShuffledOptions() {
    final shuffledOptions = List.of(options);
    shuffledOptions.shuffle();
    return shuffledOptions;
  }

  Map<String, dynamic> toJson() {
    return {question: question, 'options': options};
  }
}
