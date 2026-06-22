import 'package:code_nexa_admin/view/custom_widgets/coustomize_appbar.dart';
import 'package:code_nexa_admin/view/features/analytics/controller/analytics_controller.dart';
import 'package:code_nexa_admin/view/features/analytics/view/student_analytics_screen.dart';

import 'package:code_nexa_admin/view/features/upload_course_content/view/lecture_actions.dart';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import '../controller/lecture_controller.dart';

class LecturesView extends StatelessWidget {
  final String courseName;
  final aSontroller = Get.put(AnalyticsGetxController());

  LecturesView({super.key, required this.courseName});

  final controller = Get.put(LectureController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(title: courseName),

      body: Obx(() {
        if (controller.lectures.isEmpty) {
          return Center(
            child: Text("No lectures added yet", style: GoogleFonts.poppins()),
          );
        }
        return ListView.builder(
          itemCount: controller.lectures.length,

          itemBuilder: (context, index) {
            final lecture = controller.lectures[index];

            final expiresAt = lecture.expiresAt.toDate();
            final isExpired = DateTime.now().isAfter(expiresAt);

            return Padding(
              padding: EdgeInsets.only(bottom: 10.0),
              child: Card(
                shadowColor: Colors.grey.shade300,
                elevation: 10,
                child: ListTile(
                  onTap: () => Get.to(
                    () => LectureActionOptions(
                      courseId: controller.courseId,
                      lectureId: lecture.lectureId,
                      lectureTitle: lecture.lectureName,
                    ),
                  ),
                  trailing: Icon(Icons.arrow_forward_ios),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                  leading: CircleAvatar(
                    backgroundColor: const Color(0xFF2D3C59),
                    child: Text(
                      '${index + 1}',
                      style: GoogleFonts.poppins(color: Colors.white),
                    ),
                  ),
                  title: Text(
                    'Lecture ${index + 1}: ${lecture.lectureName}',
                    style: GoogleFonts.poppins(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  subtitle: isExpired
                      ? Row(
                          spacing: 10,
                          children: [
                            Icon(
                              Icons.circle_rounded,
                              color: Colors.red,
                              size: 12,
                            ),
                            Text(
                              "Link expired",
                              style: GoogleFonts.poppins(fontSize: 12),
                            ),
                          ],
                        )
                      : Row(
                          spacing: 10,
                          children: [
                            Icon(
                              Icons.circle_rounded,
                              color: Colors.green,
                              size: 12,
                            ),
                            Text(
                              "Link is active",
                              style: GoogleFonts.poppins(
                                fontSize: 12,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        ),
                ),
              ),
            );
          },
        );
      }),

      floatingActionButton: Container(
        decoration: BoxDecoration(
          color: Color(0xFF2D3C59),
          borderRadius: BorderRadius.circular(30),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            IconButton(
              // backgroundColor: const Color(0xFF2D3C59),
              // shape: CircleBorder(),
              onPressed: () => _showAddLectureBottomSheet(),
              icon: const Icon(Icons.add, color: Colors.white),
            ),
            SizedBox(width: 12),
            IconButton(
              color: const Color(0xFF2D3C59),

              onPressed: () {
                Get.to(
                  () => StudentAnalyticsScreen(),
                  arguments: controller.courseId,
                );
              },
              icon: const Icon(Icons.analytics, color: Colors.white),
            ),
          ],
        ),
      ),
    );
  }

  /// 📥 BottomSheet
  void _showAddLectureBottomSheet() {
    Get.bottomSheet(
      Container(
        padding: const EdgeInsets.all(16),
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              "Add Lecture",
              style: GoogleFonts.poppins(
                fontSize: 18,
                fontWeight: FontWeight.w600,
              ),
            ),

            const SizedBox(height: 16),

            TextField(
              style: GoogleFonts.poppins(fontSize: 14),

              controller: controller.lectureNameController,
              decoration: InputDecoration(
                labelText: "Lecture Name",
                labelStyle: GoogleFonts.poppins(fontSize: 14),
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 12),

            TextField(
              style: GoogleFonts.poppins(fontSize: 14),

              controller: controller.videoLinkController,
              decoration: InputDecoration(
                labelText: "Video Link",
                labelStyle: GoogleFonts.poppins(fontSize: 14),

                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 20),

            Obx(
              () => SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  style: ButtonStyle(
                    backgroundColor: WidgetStatePropertyAll(Color(0xFF2D3C59)),
                  ),
                  onPressed: controller.isSaving.value
                      ? null
                      : controller.saveLecture,
                  child: controller.isSaving.value
                      ? const CircularProgressIndicator(color: Colors.white)
                      : Text(
                          "Save Lecture",
                          style: GoogleFonts.poppins(
                            fontSize: 14,
                            color: Colors.white,
                          ),
                        ),
                ),
              ),
            ),
          ],
        ),
      ),
      isScrollControlled: true,
    );
  }
}
