import 'dart:developer';

import 'package:code_nexa_admin/view/custom_widgets/coustomize_appbar.dart';
import 'package:code_nexa_admin/view/features/upload_course_content/controller/add_assignment_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

class AddAssignmentView extends StatelessWidget {
  final String courseId;
  final String lectureId;

  AddAssignmentView({
    super.key,
    required this.courseId,
    required this.lectureId,
  });

  final titleCtrl = TextEditingController();

  @override
  Widget build(BuildContext context) {
    log("AddAssignmentView: courseId=$courseId, lectureId=$lectureId");
    final controller = Get.put(
      AssignmentController(
        courseId: courseId,
        lectureId: lectureId, //  auto lecture id passed
      ),
    );

    return Scaffold(
      appBar: CustomAppBar(title: "Add Assignment"),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: titleCtrl,
              style: GoogleFonts.poppins(),
              decoration: InputDecoration(
                labelText: "Assignment Title",
                labelStyle: GoogleFonts.poppins(),
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),

            GetBuilder<AssignmentController>(
              builder: (_) => ElevatedButton.icon(
                style: ButtonStyle(
                  backgroundColor: WidgetStatePropertyAll<Color>(
                    const Color(0xFF2D3C59),
                  ),
                  minimumSize: WidgetStatePropertyAll<Size>(
                    const Size.fromHeight(50),
                  ),
                ),
                icon: const Icon(Icons.picture_as_pdf, color: Colors.white),
                label: Text(
                  controller.pdfFile == null ? "Pick PDF" : "PDF Selected",
                  style: GoogleFonts.poppins(color: Colors.white),
                ),
                onPressed: controller.pickPdf,
              ),
            ),

            const SizedBox(height: 24),

            Obx(
              () => ElevatedButton(
                onPressed: controller.isLoading.value
                    ? null
                    : () {
                        controller.uploadAssignment(titleCtrl.text.trim());
                      },
                style: ElevatedButton.styleFrom(
                  minimumSize: const Size.fromHeight(50),
                  backgroundColor: const Color(0xFF2D3C59),
                ),
                child: controller.isLoading.value
                    ? const CircularProgressIndicator()
                    : Text(
                        "Upload Assignment",
                        style: GoogleFonts.poppins(
                          color: Colors.white,
                          fontWeight: FontWeight.w500,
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
