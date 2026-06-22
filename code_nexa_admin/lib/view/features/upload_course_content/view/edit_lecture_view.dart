import 'package:code_nexa_admin/view/custom_widgets/coustomize_appbar.dart';
import 'package:code_nexa_admin/view/features/upload_course_content/controller/edit_lecture_controller.dart';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

class EditLectureScreen extends StatelessWidget {
  final String courseId;
  final String lectureId;

  EditLectureScreen({
    super.key,
    required this.courseId,
    required this.lectureId,
  });

  final TextEditingController linkController = TextEditingController();

  final EditLectureController controller = Get.put(EditLectureController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(title: "Edit Lecture"),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: linkController,
              style: GoogleFonts.poppins(),
              decoration: InputDecoration(
                labelText: "Video Link",
                labelStyle: GoogleFonts.poppins(),
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () async {
                await controller.updateLectureVideo(
                  courseId: courseId,
                  lectureId: lectureId,
                  newLink: linkController.text.trim(),
                );

                Get.back();
                Get.snackbar("Success", "Lecture Updated");
              },
              style: ElevatedButton.styleFrom(
                minimumSize: const Size.fromHeight(50),
                backgroundColor: const Color(0xFF2D3C59),
              ),
              child: Text(
                "Save",
                style: GoogleFonts.poppins(
                  color: Colors.white,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
