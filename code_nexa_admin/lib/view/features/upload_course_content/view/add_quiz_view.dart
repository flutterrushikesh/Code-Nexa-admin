import 'package:code_nexa_admin/view/custom_widgets/coustomize_appbar.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import '../controller/quiz_controller.dart';

class AddQuizView extends StatelessWidget {
  final String courseId;
  final String lectureId;

  const AddQuizView({
    super.key,
    required this.courseId,
    required this.lectureId,
  });

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(
      QuizController(courseId: courseId, lectureId: lectureId),
    );

    return Scaffold(
      appBar: CustomAppBar(title: "Add Quiz"),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// 🔹 Quiz Title
            TextField(
              controller: controller.quizTitleController,
              style: GoogleFonts.poppins(),
              decoration: InputDecoration(
                labelText: "Quiz Title",
                labelStyle: GoogleFonts.poppins(),
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 20),

            /// 🔹 Excel Select Button
            ElevatedButton.icon(
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF2D3C59),
              ),
              icon: const Icon(Icons.file_present, color: Colors.white),
              label: Text(
                controller.excelFile == null
                    ? "Select Excel Sheet"
                    : "Excel Selected",
                style: GoogleFonts.poppins(color: Colors.white),
              ),
              onPressed: controller.pickExcel,
            ),

            const SizedBox(height: 16),

            /// 🔹 Upload Button
            Obx(
              () => SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF2D3C59),
                  ),
                  onPressed: controller.isUploading.value
                      ? null
                      : controller.uploadQuiz,
                  child: controller.isUploading.value
                      ? const CircularProgressIndicator(color: Colors.white)
                      : Text(
                          "Upload Quiz",
                          style: GoogleFonts.poppins(color: Colors.white),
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
