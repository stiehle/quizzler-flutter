import 'package:flutter/material.dart';
import 'package:quizzler/src/features/questions/questions.dart';
// import 'package:quizzler/src/features/questions/questions.dart';
import 'src/features/questions/quiz_brain.dart';

QuizBrain quizBrain = QuizBrain();

void main() => runApp(Quizzler());

class Quizzler extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        backgroundColor: Colors.grey.shade900,
        body: SafeArea(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 10.0),
            child: QuizPage(),
          ),
        ),
      ),
    );
  }
}

class QuizPage extends StatefulWidget {
  @override
  _QuizPageState createState() => _QuizPageState();
}

class _QuizPageState extends State<QuizPage> {
  List<Icon> scoreKeeper = [
    // Icon(Icons.check_box, color: Colors.green),
    // Icon(Icons.check_box_outline_blank, color: Colors.red),
  ];

  // List<String> questions = [
  //   'You can lead a cow down stairs but not up stairs.',
  //   'Approximately one quarter of human bones are in the feet.',
  //   'A slug\'s blood is green.',
  // ];

  // Statt questionNumber und questionBank[questionNumber]
  late Iterator<Question> questionIterator;

  Question? currentQuestion; // Die aktuelle Frage, oder null wenn fertig

  @override
  void initState() {
    super.initState();
    // Iterator initialisieren und zur ersten Frage gehen
    questionIterator = quizBrain.questions.iterator;
    _nextQuestion();
  }

  // Methode, um zur nächsten Frage zu gehen
  void _nextQuestion() {
    if (questionIterator.moveNext()) {
      setState(() {
        currentQuestion = questionIterator.current;
      });
    } else {
      setState(() {
        currentQuestion = null; // Signalisiert: Quiz zu Ende
      });
    }
  }

  // int questionNumber = 0;

  // List<bool> answers = [false, true, true];

  // List<Question> questionBank = quizBrain.questions;
  // final questionBank = quizBrain.questions;

  // void checkAnswer(bool userPickedAnswer) {
  //   bool correctAnswer = questionBank[questionNumber].answer;

  //   setState(() {
  //     if (userPickedAnswer == correctAnswer) {
  //       scoreKeeper.add(Icon(Icons.check, color: Colors.green));
  //     } else {
  //       scoreKeeper.add(Icon(Icons.close, color: Colors.red));
  //     }

  //     questionNumber++;
  //   });
  // }

  void checkAnswer(bool userPickedAnswer) {
    if (currentQuestion == null) return; // Quiz schon vorbei

    bool correctAnswer = currentQuestion!.answer;

    setState(() {
      if (userPickedAnswer == correctAnswer) {
        scoreKeeper.add(const Icon(Icons.check, color: Colors.green));
      } else {
        scoreKeeper.add(const Icon(Icons.close, color: Colors.red));
      }

      // Nächste Frage laden
      _nextQuestion();

      // Optional: Am Ende ein Dialog zeigen
      if (currentQuestion == null) {
        WidgetsBinding.instance.addPostFrameCallback((_) {
          showDialog(
            context: context,
            builder: (context) => AlertDialog(
              title: const Text('Quiz beendet!'),
              content:
                  Text('Du hast ${scoreKeeper.length} Fragen beantwortet.'),
              actions: [
                TextButton(
                  onPressed: () {
                    Navigator.of(context).pop();
                    resetQuiz();
                  },
                  child: const Text('Nochmal spielen'),
                ),
              ],
            ),
          );
        });
      }

      // Test
      // Optional: Am Ende ein Dialog zeigen
      // if (currentQuestion == null) {
      //   showDialog(
      //     context: context,
      //     builder: (context) => AlertDialog(
      //       title: const Text('Quiz beendet!'),
      //       content: Text('Du hast ${scoreKeeper.length} Fragen beantwortet.'),
      //       actions: [
      //         TextButton(
      //           onPressed: () {
      //             Navigator.of(context).pop();
      //             resetQuiz();
      //           },
      //           child: const Text('Nochmal spielen'),
      //         ),
      //       ],
      //     ),
      //   );
      // }
    });
  }

  void resetQuiz() {
    setState(() {
      scoreKeeper.clear();
      questionIterator = quizBrain.questions.iterator;
      _nextQuestion();
    });
  }

  // @override
  // Widget build(BuildContext context) {
  //   return Column(
  //     mainAxisAlignment: MainAxisAlignment.spaceBetween,
  //     crossAxisAlignment: CrossAxisAlignment.stretch,
  //     children: <Widget>[
  //       Expanded(
  //         flex: 5,
  //         child: Padding(
  //           padding: EdgeInsets.all(10.0),
  //           child: Center(
  //             child: Text(
  //               // the current question
  //               questionBank[questionNumber].text,
  //               textAlign: TextAlign.center,
  //               style: TextStyle(
  //                 fontSize: 25.0,
  //                 color: Colors.white,
  //               ),
  //             ),
  //           ),
  //         ),
  //       ),
  //       Expanded(
  //         child: Padding(
  //           padding: EdgeInsets.all(15.0),
  //           child: TextButton(
  //             style: TextButton.styleFrom(
  //               backgroundColor: Colors.green,
  //             ),
  //             // textColor: Colors.white,
  //             // color: Colors.green,
  //             child: const Text(
  //               'True',
  //               style: TextStyle(
  //                 color: Colors.white,
  //                 fontSize: 20.0,
  //               ),
  //             ),
  //             onPressed: () {
  //               //The user picked true.
  //               checkAnswer(true);
  //             },
  //           ),
  //         ),
  //       ),
  //       Expanded(
  //         child: Padding(
  //           padding: EdgeInsets.all(15.0),
  //           child: TextButton(
  //             style: TextButton.styleFrom(
  //               backgroundColor: Colors.red,
  //             ),
  //             // color: Colors.red,
  //             child: const Text(
  //               'False',
  //               style: TextStyle(
  //                 fontSize: 20.0,
  //                 color: Colors.white,
  //               ),
  //             ),
  //             onPressed: () {
  //               //The user picked false.
  //               checkAnswer(false);
  //             },
  //           ),
  //         ),
  //       ),
  //       Row(children: scoreKeeper)
  //     ],
  //   );
  // }

  @override
  Widget build(BuildContext context) {
    // Wenn keine Frage mehr da ist, zeige z. B. "Quiz beendet"
    if (currentQuestion == null && scoreKeeper.isNotEmpty) {
      return Container(
          // child: Column(
          //   // mainAxisAlignment: MainAxisAlignment.center,
          //   children: [
          //     Expanded(child: const SizedBox(height: 40)),
          //     const Text(
          //       'Quiz beendet!',
          //       style: TextStyle(fontSize: 30, color: Colors.white),
          //     ),
          //     const SizedBox(height: 20),
          //     ElevatedButton(
          //       onPressed: resetQuiz,
          //       child: const Text('Nochmal spielen'),
          //     ),
          //     Expanded(child: const SizedBox(height: 40)),
          //     Padding(
          //       padding: const EdgeInsets.all(8.0),
          //       child: Container(
          //         color: const Color.fromARGB(255, 68, 71, 67),
          //         child: SizedBox(
          //           child: Row(children: scoreKeeper),
          //           height: 40,
          //         ),
          //       ),
          //     ),
          //   ],
          // ),
          );
    }

    // Normale Quiz-Ansicht
    return Column(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        Expanded(
          flex: 5,
          child: Padding(
            padding: const EdgeInsets.all(10.0),
            child: Center(
              child: Text(
                currentQuestion?.text ?? 'Lade...', // Sicherheitsfall
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 25.0,
                  color: Colors.white,
                ),
              ),
            ),
          ),
        ),
        Expanded(
          child: Padding(
            padding: const EdgeInsets.all(15.0),
            child: TextButton(
              style: TextButton.styleFrom(backgroundColor: Colors.green),
              onPressed:
                  currentQuestion != null ? () => checkAnswer(true) : null,
              child: const Text(
                'True',
                style: TextStyle(color: Colors.white, fontSize: 20.0),
              ),
            ),
          ),
        ),
        Expanded(
          child: Padding(
            padding: const EdgeInsets.all(15.0),
            child: TextButton(
              style: TextButton.styleFrom(backgroundColor: Colors.red),
              onPressed:
                  currentQuestion != null ? () => checkAnswer(false) : null,
              child: const Text(
                'False',
                style: TextStyle(fontSize: 20.0, color: Colors.white),
              ),
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: Container(
            color: const Color(0xFF343633),
            child: SizedBox(
              child: Row(children: scoreKeeper),
              height: 40,
            ),
          ),
        ),
      ],
    );
  }
}

/*
question1: 'You can lead a cow down stairs but not up stairs.', false,
question2: 'Approximately one quarter of human bones are in the feet.', true,
question3: 'A slug\'s blood is green.', true,
*/
