import 'dart:developer';
import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:code_nexa_admin/view/features/upload_course_content/model/question_model.dart';
import 'package:code_nexa_admin/view/features/upload_course_content/model/quiz_model.dart';
import 'package:excel/excel.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class QuizController extends GetxController {
  final String courseId;
  final String lectureId;

  QuizController({required this.courseId, required this.lectureId});

  final quizTitleController = TextEditingController();
  File? excelFile;
  var isUploading = false.obs;

  /// Pick Excel
  Future<void> pickExcel() async {
    final result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['xlsx'],
    );

    if (result != null) {
      excelFile = File(result.files.single.path!);
      log("$excelFile");
      update();
    }
  }

  /// Upload Quiz
  Future<void> uploadQuiz() async {
    if (quizTitleController.text.trim().isEmpty) {
      Get.snackbar("Error", "Quiz title required");
      return;
    }

    if (excelFile == null) {
      Get.snackbar("Error", "Please select Excel file");
      return;
    }

    try {
      isUploading.value = true;

      final bytes = excelFile!.readAsBytesSync();
      final excel = Excel.decodeBytes(bytes);
      final sheet = excel.tables.values.first;

      List<QuestionModel> questions = [];

      /// 🔥 Excel → List of Questions
      for (int i = 1; i < sheet.rows.length; i++) {
        final row = sheet.rows[i];

        questions.add(
          QuestionModel(
            question: row[0]?.value.toString() ?? '',
            optionA: row[1]?.value.toString() ?? '',
            optionB: row[2]?.value.toString() ?? '',
            optionC: row[3]?.value.toString() ?? '',
            optionD: row[4]?.value.toString() ?? '',
            correctAnswer: row[5]?.value.toString() ?? '',
          ),
        );
      }

      /// 🔥 Single Quiz Document
      final quizModel = QuizModel(
        quizTitle: quizTitleController.text.trim(),
        questions: questions,
      );

      await FirebaseFirestore.instance
          .collection('courses')
          .doc(courseId)
          .collection('lectures')
          .doc(lectureId)
          .collection('quizzes')
          .add(quizModel.toJson());

      Get.back();
      Get.snackbar("Success", "Quiz uploaded successfully");
    } catch (e) {
      Get.snackbar("Error", e.toString());
    } finally {
      isUploading.value = false;
    }
  }
}
