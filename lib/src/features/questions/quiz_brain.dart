import 'dart:collection';
import 'questions.dart';

class QuizBrain {
  // QuizBrain implementation

  final List<Question> _questions = [
    Question(
        id: 'q1',
        text: 'You can lead a cow down stairs but not up stairs.',
        answer: false),
    Question(
        id: 'q2',
        text: 'Approximately one quarter of human bones are in the feet.',
        answer: true),
    Question(id: 'q3', text: 'A slug\'s blood is green.', answer: true),
    Question(
        id: 'q4',
        text: 'Some cats are actually allergic to humans',
        answer: true),
    Question(
        id: 'q5',
        text: 'You can lead a cow down stairs but not up stairs.',
        answer: false),
    Question(
        id: 'q6',
        text: 'Approximately one quarter of human bones are in the feet.',
        answer: true),
    Question(id: 'q7', text: 'A slug\'s blood is green.', answer: true),
    Question(
        id: 'q8',
        text: 'Buzz Aldrin\'s mother\'s maiden name was \"Moon\".',
        answer: true),
    Question(
        id: 'q9',
        text: 'It is illegal to pee in the Ocean in Portugal.',
        answer: true),
    Question(
        id: 'q10',
        text:
            'No piece of square dry paper can be folded in half more than 7 times.',
        answer: false),
    Question(
        id: 'q11',
        text:
            'In London, UK, if you happen to die in the House of Parliament, you are technically entitled to a state funeral, because the building is considered too sacred a place.',
        answer: true),
    Question(
        id: 'q12',
        text:
            'The loudest sound produced by any animal is 188 decibels. That animal is the African Elephant.',
        answer: false),
    Question(
        id: 'q13',
        text:
            'The total surface area of two human lungs is approximately 70 square metres.',
        answer: true),
    Question(
        id: 'q14',
        text: 'Google was originally called \"Backrub\".',
        answer: true),
    Question(
        id: 'q15',
        text:
            'Chocolate affects a dog\'s heart and nervous system; a few ounces are enough to kill a small dog.',
        answer: true),
    Question(
        id: 'q16',
        text:
            'In West Virginia, USA, if you accidentally hit an animal with your car, you are free to take it home to eat.',
        answer: true),
  ];

  List<Question> get questions => UnmodifiableListView(_questions);

  void addQuestion(Question q) {
    _questions.add(q);
    // Optional: notifyListeners() bei ChangeNotifier
  }
}
