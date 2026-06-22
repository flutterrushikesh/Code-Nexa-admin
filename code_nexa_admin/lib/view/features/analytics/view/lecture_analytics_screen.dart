import 'package:code_nexa_admin/view/custom_widgets/coustomize_appbar.dart';

import 'package:code_nexa_admin/view/features/analytics/controller/lecture_analytics_controller.dart';
import 'package:code_nexa_admin/view/features/home_screen/controller/student_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';

class LectureAnalyticsScreen extends StatelessWidget {
  final String courseId;
  final String lectureId;
  final String lectureTitle;
  final StudentController sController = Get.find<StudentController>();

  LectureAnalyticsScreen({
    super.key,
    required this.courseId,
    required this.lectureId,
    required this.lectureTitle,
  });

  String formatDateTime(DateTime dt) {
    return DateFormat('dd MMM yyyy, hh:mm a').format(dt);
  }

  String formatWatchTime(int seconds) {
    if (seconds < 60) {
      return "$seconds sec";
    }

    if (seconds < 3600) {
      final minutes = seconds ~/ 60;
      return "$minutes min";
    }

    final hours = seconds ~/ 3600;
    final minutes = (seconds % 3600) ~/ 60;

    if (minutes == 0) {
      return "$hours hr";
    }

    return "$hours hr $minutes min";
  }

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(LectureAnalyticsController());
    controller.init(courseId, lectureId);

    return Scaffold(
      appBar: CustomAppBar(title: lectureTitle),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }

        if (controller.students.isEmpty) {
          return Center(child: Text("No Data", style: GoogleFonts.poppins()));
        }

        return ListView.builder(
          itemCount: controller.students.length,
          itemBuilder: (context, index) {
            final s = controller.students[index];

            return Card(
              child: ListTile(
                leading: CircleAvatar(
                  backgroundColor: const Color(0xFF2D3C59),
                  child: Text(
                    s.studentName[0].toUpperCase(),
                    style: GoogleFonts.poppins(
                      fontSize: 12,
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                title: Text(
                  "Student: ${s.studentName}",
                  style: GoogleFonts.poppins(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                  ),
                ),

                subtitle: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  spacing: 5,
                  children: [
                    Text(
                      "Quiz Score: ${s.quizScore}",
                      style: GoogleFonts.poppins(fontSize: 12),
                    ),

                    Text("Watch Time: ${formatWatchTime(s.watchTime)}"),

                    Text(
                      formatDateTime(s.lastSeen.toDate()),
                      style: GoogleFonts.poppins(fontSize: 12),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      }),
    );
  }
}
