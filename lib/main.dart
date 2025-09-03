import 'package:flutter/material.dart';

void main() {
  runApp(myApp());
}

class myApp extends StatelessWidget {
  const myApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: QuizApp());
  }
}

class QuizApp extends StatefulWidget {
  const QuizApp({super.key});

  @override
  State createState() => _QuizAppState();
}

class _QuizAppState extends State {
  List<Map> allQuestions = [
    {
      'question': "Who is The founder of the Maratha Empire?",
      'options': [
        "Chh. Sambhaji maharaj",
        "Chh. Shivaji Maharaj",
        "Balaji Vishwanath",
        "Shahu Maharaj",
      ],
      'correctAnswer': 1,
    },

    {
      'question':
          "Which fort was the capital of the Maratha Empire under Shivaji Maharaj?",
      'options': [
        "Pratapgad Fort",
        "Sinhagad Fort",
        "Raigad Fort",
        "Torna Fort",
      ],
      'correctAnswer': 2,
    },

    {
      'question':
          "Who was Shivaji Maharaj's chief military commander at the Battle of Pavan Khind?",
      'options': [
        "Tanaji Malusare",
        "Baji Prabhu Deshpande",
        "Netaji Palkar",
        "Yesaji Kank",
      ],
      'correctAnswer': 1,
    },

    {
      'question':
          "Which fort was Shivaji Maharaj first conquest at the age of 16?",
      'options': ["Torna Fort", "Raigad Fort", "Rajgad Fort", "Pratapgad Fort"],
      'correctAnswer': 0,
    },

    {
      'question': "Who was the chief architect of Raigad Fort?",
      'options': [
        "Netaji Palkar",
        "Baji Prabhu",
        "Tanaji Malusare",
        "Hiroji Indulkar",
      ],
      'correctAnswer': 3,
    },

    {
      'question':
          "Which treaty was signed between Shivaji Maharaj and the Mughals in 1665?",
      'options': [
        "Treaty of Salbai",
        "Treaty of Purandar",
        "Treaty of Bassein",
        "Treaty of Surat",
      ],
      'correctAnswer': 1,
    },

    {
      'question':
          "Where was Shivaji Maharaj imprisoned by Aurangzeb before escaping?",
      'options': ["Agra", "Delhi", "Surat", "jinji"],
      'correctAnswer': 0,
    },

    {
      'question': "What was the name of Shivaji Maharaj's navy admiral?",
      'options': [
        "Kanhoji Angre",
        "Netaji Palkar",
        "Tanaji Malusare",
        "Hambirrao Mohite",
      ],
      'correctAnswer': 0,
    },

    {
      'question':
          "Who fought alongside Shivaji Maharaj in the famous Battle of Sinhagad (1670)?",
      'options': [
        "Baji Prabhu Deshpande",
        "Hiroji Indulkar",
        "Tanaji Malusare",
        "Netaji Palkar",
      ],
      'correctAnswer': 2,
    },

    {
      'question':
          "Which fort is known as the place of Shivaji Maharaj’s coronation?",
      'options': ["Rajgad Fort", "Raigad Fort", "Torna Fort", "Pratapgad Fort"],
      'correctAnswer': 1,
    },
  ];

  int currentQuestionIndex = 0;
  int selectedQuestionIndex = -1;
  bool isQuestionPage = true;
  int marks = 0;

  WidgetStatePropertyAll<Color?> checkAnswer(int answerIndex) {
    if (selectedQuestionIndex != -1) {
      if (answerIndex == allQuestions[currentQuestionIndex]['correctAnswer']) {
        return WidgetStatePropertyAll(Colors.green);
      } else if (selectedQuestionIndex == answerIndex) {
        return WidgetStatePropertyAll(Colors.red);
      } else {
        return WidgetStatePropertyAll(null);
      }
    }
    return WidgetStatePropertyAll(null);
  }

  @override
  Widget build(BuildContext context) {
    return quizAppPage();
  }

  Scaffold quizAppPage() {
    if (isQuestionPage == true) {
      return Scaffold(
        appBar: AppBar(
          centerTitle: true,
          title: Text(
            "Quiz App",
            style: TextStyle(
              fontSize: 30,
              fontWeight: FontWeight.w800,
              color: Colors.black,
            ),
          ),
          backgroundColor: const Color.fromARGB(255, 253, 165, 2),
        ),

        body: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              SizedBox(height: 15),
              Row(
                children: [
                  SizedBox(width: 100),
                  Text(
                    "Questions : ${currentQuestionIndex + 1} / ${allQuestions.length}",
                    style: TextStyle(
                      fontSize: 25,
                      fontWeight: FontWeight.w700,
                      color: Colors.black,
                    ),
                  ),
                ],
              ),

              SizedBox(height: 50),

              SizedBox(
                height: 155,
                width: 350,
                child: Text(
                  allQuestions[currentQuestionIndex]['question'],
                  style: TextStyle(
                    fontSize: 27,
                    fontWeight: FontWeight.w600,
                    color: Color.fromARGB(255, 49, 20, 1),
                  ),
                  textAlign: TextAlign.justify,
                ),
              ),

              SizedBox(height: 20),

              SizedBox(
                height: 70,
                width: 300,
                child: ElevatedButton(
                  style: ButtonStyle(backgroundColor: checkAnswer(0)),
                  onPressed: () {
                    if (selectedQuestionIndex == -1) {
                      selectedQuestionIndex = 0;
                      setState(() {});
                    }
                  },
                  child: Text(
                    allQuestions[currentQuestionIndex]['options'][0],
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.w600,
                      color: Colors.black,
                    ),
                  ),
                ),
              ),

              SizedBox(height: 20),

              SizedBox(
                height: 70,
                width: 300,
                child: ElevatedButton(
                  style: ButtonStyle(backgroundColor: checkAnswer(1)),
                  onPressed: () {
                    if (selectedQuestionIndex == -1) {
                      selectedQuestionIndex = 1;
                      setState(() {});
                    }
                  },
                  child: Text(
                    allQuestions[currentQuestionIndex]['options'][1],
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.w600,
                      color: Colors.black,
                    ),
                  ),
                ),
              ),

              SizedBox(height: 20),

              SizedBox(
                height: 70,
                width: 300,
                child: ElevatedButton(
                  style: ButtonStyle(backgroundColor: checkAnswer(2)),
                  onPressed: () {
                    if (selectedQuestionIndex == -1) {
                      selectedQuestionIndex = 2;
                      setState(() {});
                    }
                  },
                  child: Text(
                    allQuestions[currentQuestionIndex]['options'][2],
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.w600,
                      color: Colors.black,
                    ),
                  ),
                ),
              ),

              SizedBox(height: 20),

              SizedBox(
                height: 70,
                width: 300,
                child: ElevatedButton(
                  style: ButtonStyle(backgroundColor: checkAnswer(3)),
                  onPressed: () {
                    if (selectedQuestionIndex == -1) {
                      selectedQuestionIndex = 3;
                      setState(() {});
                    }
                  },
                  child: Text(
                    allQuestions[currentQuestionIndex]['options'][3],
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.w600,
                      color: Colors.black,
                    ),
                  ),
                ),
              ),

              SizedBox(height: 70),

              Row(
                children: [
                  SizedBox(width: 270),
                  FloatingActionButton.extended(
                    onPressed: () {
                      if (selectedQuestionIndex == -1) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(
                              "Please Select The Option !!",
                              style: TextStyle(
                                fontSize: 25,
                                fontWeight: FontWeight.w600,
                                color: Colors.black,
                              ),
                              textAlign: TextAlign.center,
                            ),
                            duration: Duration(seconds: 2),
                            backgroundColor: const Color.fromARGB(255, 228, 102, 86),
                          ),
                        );
                        return;
                      }

                      if (selectedQuestionIndex ==
                          allQuestions[currentQuestionIndex]['correctAnswer']) {
                        marks++;
                      }
                      if (selectedQuestionIndex != -1) {
                        if (currentQuestionIndex < allQuestions.length - 1) {
                          currentQuestionIndex++;
                          selectedQuestionIndex = -1;
                        } else {
                          isQuestionPage = false;
                        }
                        setState(() {});
                      }
                    },
                    label: Text(
                      "Next",
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.w600,
                        color: Colors.black,
                      ),
                    ),
                    icon: Icon(
                      Icons.fast_forward_outlined,
                      size: 22,
                      color: Colors.black,
                    ),
                    backgroundColor: const Color.fromARGB(255, 253, 165, 2),
                  ),
                ],
              ),
            ],
          ),
        ),
      );
    } else {
      int score = ((marks / allQuestions.length) * 100).round();

      return Scaffold(
        appBar: AppBar(
          backgroundColor: const Color.fromARGB(255, 253, 165, 2),
          centerTitle: true,
          title: Text(
            "Quiz Result",
            style: TextStyle(
              fontSize: 30,
              fontWeight: FontWeight.w800,
              color: Colors.black,
            ),
          ),
        ),

        body: Padding(
          padding: const EdgeInsets.all(10.0),
          child: Column(
            children: [
              SizedBox(height: 10),

              Text(
                "Congratulations !!",
                style: TextStyle(
                  fontSize: 35,
                  fontWeight: FontWeight.w600,
                  color: Color.fromARGB(255, 253, 165, 2),
                ),
              ),

              SizedBox(height: 5),

              Text(
                "You Successfully Completed Quiz",
                style: TextStyle(
                  fontSize: 25,
                  fontWeight: FontWeight.w600,
                  color: Colors.black,
                ),
              ),

              SizedBox(height: 10),

              Image.network(
                "https://img.freepik.com/free-vector/realistic-illustration-gold-cup-with-red-ribbon-winner-leader-champion_1262-13474.jpg?w=360",
                fit: BoxFit.cover,
                height: 500,
                width: 500,
              ),
              SizedBox(height: 10),

              Text(
                "Your Marks : $marks / ${allQuestions.length}",
                style: TextStyle(
                  fontSize: 25,
                  fontWeight: FontWeight.w600,
                  color: Colors.black,
                ),
              ),

              SizedBox(height: 10),

              Text(
                "Your Quiz Score : $score %",
                style: TextStyle(
                  fontSize: 25,
                  fontWeight: FontWeight.w600,
                  color: Colors.black,
                ),
              ),

              SizedBox(height: 10),

              SizedBox(
                height: 60,
                width: 250,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Color.fromARGB(255, 253, 165, 2),
                  ),
                  onPressed: () {
                    setState(() {
                      isQuestionPage = true; 
                      currentQuestionIndex = 0;
                      marks = 0;
                      selectedQuestionIndex = -1;
                    });
                  },
                  child: Text(
                    "Try Again !!",
                    style: TextStyle(
                      fontSize: 25,
                      fontWeight: FontWeight.w600,
                      color: Colors.black,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      );
    }
  }
}
