import 'package:code_nexa_admin/view/features/upload_course_content/model/question_model.dart';

class QuizModel {
  final String quizTitle;
  final List<QuestionModel> questions;

  QuizModel({required this.quizTitle, required this.questions});

  Map<String, dynamic> toJson() => {
    'quizTitle': quizTitle,
    'questions': questions.map((q) => q.toJson()).toList(),
    'createdAt': DateTime.now(),
  };
}
