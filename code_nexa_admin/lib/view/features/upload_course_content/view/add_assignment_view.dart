import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controller/add_assignment_controller.dart';

class AddAssignmentView extends StatelessWidget {
  AddAssignmentView({super.key});

  final controller = Get.put(AddAssignmentController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Add Assignment")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            /// Assignment Title
            TextField(
              controller: controller.titleController,
              decoration: const InputDecoration(
                labelText: "Assignment Title",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 16),

            /// Pick PDF
            Obx(
              () => ListTile(
                leading: const Icon(Icons.picture_as_pdf),
                title: Text(
                  controller.pdfFile.value == null
                      ? "Select PDF"
                      : "PDF Selected",
                ),
                trailing: const Icon(Icons.upload_file),
                onTap: controller.pickPdf,
              ),
            ),

            const SizedBox(height: 24),

            /// Upload Button
            Obx(
              () => SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: controller.isUploading.value
                      ? null
                      : controller.uploadAssignment,
                  child: controller.isUploading.value
                      ? const CircularProgressIndicator(color: Colors.white)
                      : const Text("Upload Assignment"),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
