import 'package:code_nexa_admin/view/custom_widgets/coustomize_appbar.dart';
import 'package:code_nexa_admin/view/features/analytics/controller/analytics_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';

class StudentAnalyticsScreen extends StatelessWidget {
  StudentAnalyticsScreen({super.key});
  final AnalyticsGetxController controller =
      Get.find<AnalyticsGetxController>();

  String formatDateTime(DateTime dt) {
    return DateFormat('dd MMM yyyy, hh:mm a').format(dt);
  }

  @override
  Widget build(BuildContext context) {
    final argument = Get.arguments;

    /// ekdach call hoil
    controller.init(argument);

    return Scaffold(
      appBar: CustomAppBar(title: "Analytics"),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }

        if (controller.students.isEmpty) {
          return const Center(child: Text("No Students Found"));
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
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
                    ),
                  ),
                ),
                title: Text(
                  "Student Name: ${s.studentName}",
                  style: GoogleFonts.poppins(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                subtitle: Text(
                  "Score: ${s.totalQuizScore} \n${formatDateTime(s.lastSeen.toDate())}",
                  style: GoogleFonts.poppins(
                    fontSize: 12,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ),
            );
          },
        );
      }),
    );
  }
}
