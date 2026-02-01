import 'package:flutter/material.dart';
import 'question.dart';
import 'package:go_router/go_router.dart';

class Quiz1 extends StatefulWidget {
  const Quiz1({super.key});

  @override
  State<Quiz1> createState() => _Quiz1State();
}

late Question questions;

List<Question> listeQuestions = [
  Question(
    "Monkey D. Luffy rêve de devenir le Roi des Pirates",
    "La réponse est vrai",
    "assets/luffy.jfif",
    true,
  ),
  Question(
    "Gol D. Roger est le capitaine de l’équipage du Chapeau de Paille",
    "c'est Monkey D. Luffy le capitaine de l’équipage du Chapeau de Paille.",
    "assets/roger.jfif",
    false,
  ),
  Question(
    "Sanji est le navigateur de l’équipage du Chapeau de Paille",
    "Sanji n'est pas le navigateur de l'équipage du Chapeau de Paille mais le cuisinier.",
    "assets/sanji.jfif",
    false,
  ),
  Question(
    "Roronoa Zoro se bat avec trois sabres",
    "La réponse est vrai",
    "assets/zoro.jfif",
    true,
  ),
  Question(
    "Nami est une voleuse experte en cartographie",
    "La réponse est vrai",
    "assets/nami.jfif",
    true,
  ),
];

int score = 0;
int finalScore = 0;
int index = 0;

class _Quiz1State extends State<Quiz1> {
  @override
  void initState() {
    super.initState();
    questions = listeQuestions[index];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: ColorScheme.fromSeed(
          seedColor: Color.fromARGB(255, 255, 7, 7),
        ).primary,
        title: Text("Quiz"),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            Text(
              "Question N° ${index + 1}",
              style: const TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
            ),
            Text(
              "Score : $score/${listeQuestions.length}",
              style: const TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
            ),
            Card(
              elevation: 10,
              child: SizedBox(
                height: MediaQuery.of(context).size.height * 0.4,
                width: MediaQuery.of(context).size.width * 0.8,
                child: Image.asset(questions.imagePath, fit: BoxFit.cover),
              ),
            ),
            Text(
              questions.question,
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [boutton(true), boutton(false)],
            ),
          ],
        ),
      ),
    );
  }

  FilledButton boutton(bool b) {
    return FilledButton(
      onPressed: () {
        if (b == questions.reponse) {
          score++;
          bonneReponse(context);
        } else {
          mauvaiseReponse(context);
        }
      },
      child: Text(b ? "Vrai" : "Faux"),
    );
  }

  Future<Null> showResult(BuildContext context) async {
    return showDialog<Null>(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return SimpleDialog(
          title: const Text('Quiz Terminé'),
          children: <Widget>[
            Image.asset("assets/nice.jfif"),
            Text('Votre score est de $finalScore/${listeQuestions.length}'),
            FilledButton(
              child: const Text('OK'),
              onPressed: () => context.go('/'),
            ),
          ],
        );
      },
    );
  }

  Future<Null> bonneReponse(BuildContext context) async {
    return showDialog<Null>(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return SimpleDialog(
          title: const Text('Bonne Reponse'),
          children: <Widget>[
            Image.asset("assets/bien.jfif"),
            FilledButton(
              child: const Text('Suivant'),
              onPressed: () {
                Navigator.of(context).pop();
                questionSuivante();
              },
            ),
          ],
        );
      },
    );
  }

  Future<Null> mauvaiseReponse(BuildContext context) async {
    return showDialog<Null>(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return SimpleDialog(
          title: const Text('Mauvaise Reponse'),
          children: <Widget>[
            Image.asset("assets/mauvais.jfif"),
            Text('Réponse : ${questions.explication}'),
            FilledButton(
              child: const Text('Suivant'),
              onPressed: () {
                Navigator.of(context).pop();
                questionSuivante();
              },
            ),
          ],
        );
      },
    );
  }

  void questionSuivante() {
    setState(() {
      if (index < listeQuestions.length - 1) {
        index++;
        questions = listeQuestions[index];
      } else {
        showResult(context);
        index = 0;
        finalScore = score;
        score = 0;
        questions = listeQuestions[index];
      }
    });
  }
}
