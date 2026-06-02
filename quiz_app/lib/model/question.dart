class Question {
  String question;
  List<String> options;
  int correctAnswerIndex;

  Question({
    required this.correctAnswerIndex,
    required this.options,
    required this.question,
  });
}
