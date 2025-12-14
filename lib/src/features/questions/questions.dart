class Question {
  final String id;
  final String text;
  final bool answer;

  Question({required this.id, required this.text, required this.answer});

  @override
  String toString() {
    return 'Question{id: $id, text: $text, answer: $answer}';
  }
}
