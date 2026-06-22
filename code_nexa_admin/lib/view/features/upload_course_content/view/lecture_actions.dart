import 'package:code_nexa_admin/view/custom_widgets/coustomize_appbar.dart';
import 'package:code_nexa_admin/view/features/analytics/view/lecture_analytics_screen.dart';
import 'package:code_nexa_admin/view/features/upload_course_content/view/add_assignment_view.dart';
import 'package:code_nexa_admin/view/features/upload_course_content/view/add_quiz_view.dart';
import 'package:code_nexa_admin/view/features/upload_course_content/view/edit_lecture_view.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

class LectureActionOptions extends StatelessWidget {
  final String courseId;
  final String lectureId;
  final String lectureTitle;

  const LectureActionOptions({
    super.key,
    required this.courseId,
    required this.lectureId,
    required this.lectureTitle,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(title: "Lecture Actions"),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            spacing: 20,
            children: [
              /// 🔹 Add Quiz
              Expanded(
                child: GestureDetector(
                  onTap: () {
                    Get.to(
                      () =>
                          AddQuizView(courseId: courseId, lectureId: lectureId),
                    );
                  },
                  child: _actionCard(
                    title: "Add Quiz",
                    icon: Icons.quiz,
                    color: Colors.blue,
                  ),
                ),
              ),
              const SizedBox(width: 12),

              /// 🔹 Add Assignment
              Expanded(
                child: GestureDetector(
                  onTap: () {
                    Get.to(
                      () => AddAssignmentView(
                        courseId: courseId,
                        lectureId: lectureId,
                      ),
                    );
                  },
                  child: _actionCard(
                    title: "Add Assignment",
                    icon: Icons.assignment,
                    color: Colors.green,
                  ),
                ),
              ),
              Expanded(
                child: GestureDetector(
                  onTap: () {
                    Get.to(
                      () => EditLectureScreen(
                        courseId: courseId,
                        lectureId: lectureId,
                      ),
                    );
                  },
                  child: _actionCard(
                    title: "Edit Lecture",
                    icon: Icons.assignment,
                    color: const Color.fromARGB(255, 114, 98, 33),
                  ),
                ),
              ),
              Expanded(
                child: GestureDetector(
                  onTap: () {
                    Get.to(
                      () => LectureAnalyticsScreen(
                        courseId: courseId,
                        lectureId: lectureId,
                        lectureTitle: lectureTitle,
                      ),
                    );
                  },
                  child: _actionCard(
                    title: "Student Analytics",
                    icon: Icons.analytics,
                    color: const Color.fromARGB(255, 102, 19, 121),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _actionCard({
    required String title,
    required IconData icon,
    required Color color,
  }) {
    return Container(
      height: 120,
      width: 200,
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: color),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, size: 40, color: color),
          const SizedBox(height: 8),
          Text(
            title,
            style: GoogleFonts.poppins(
              fontSize: 16,
              fontWeight: FontWeight.w500,
              color: color,
            ),
          ),
        ],
      ),
    );
  }
}
