import 'package:flutter/material.dart';
import 'package:quiz_app/model/questions.dart';
import 'package:quiz_app/widget/answer_card.dart';

class QuizScreen extends StatefulWidget {
  const QuizScreen({super.key});

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  @override
  Widget build(BuildContext context) {
    final question = questions[0];

    return Scaffold(
      appBar: AppBar(title: Text('Quiz app')),
      body: Padding(
        padding: EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            Text(
              question.question,
              style: TextStyle(fontSize: 21),
              textAlign: TextAlign.center,
            ),
            ListView.builder(
              shrinkWrap: true,
              itemCount: question.options.length,
              itemBuilder: (context, index) {
                return GestureDetector(
                  onTap: () {},
                  child: AnswerCard(
                    currentIndex: index,
                    question: question.options[index],
                    isSelected: false,
                    correctAnswerIndex: null,
                    selectedAnswerIndex: null,
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
