import 'package:code_nexa_admin/view/custom_widgets/coustomize_appbar.dart';

import 'package:code_nexa_admin/view/features/course_request/controller/admin_course_request_controller.dart';
import 'package:code_nexa_admin/view/features/device_change_request/controller/device_change_controller.dart';
import 'package:code_nexa_admin/view/features/device_change_request/view/device_change_screen.dart';
import 'package:code_nexa_admin/view/features/home_screen/controller/admin_home_controller.dart';
import 'package:code_nexa_admin/view/features/home_screen/controller/student_controller.dart';
import 'package:code_nexa_admin/view/features/home_screen/view/view_all_students.dart';
import 'package:code_nexa_admin/view/features/home_screen/view/widgets/add_course_bottomsheet.dart';
import 'package:code_nexa_admin/view/features/upload_course_content/view/add_lecture_home_view.dart';
import 'package:code_nexa_admin/view/features/course_request/view/course_request_screen.dart';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';

class AdminHomeView extends StatelessWidget {
  final StudentController studentController = Get.put(StudentController());
  final AdminHomeController controller = Get.put(AdminHomeController());
  final AdminCourseRequestController courseController = Get.put(
    AdminCourseRequestController(),
  );
  final deviceController = Get.put(AdminDeviceRequestController());

  AdminHomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(title: "Admin Dashboard"),
      floatingActionButton: FloatingActionButton(
        backgroundColor: const Color(0xFF2D3C59),
        shape: CircleBorder(),
        onPressed: () => showAddCourseBottomSheet(),
        child: const Icon(Icons.add, color: Colors.white),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Students",
              style: GoogleFonts.poppins(
                fontSize: 18,
                fontWeight: FontWeight.w500,
              ),
            ),
            const SizedBox(height: 10),

            Obx(() {
              if (studentController.isLoading.value) {
                return const Center(child: CircularProgressIndicator());
              }

              if (studentController.students.isEmpty) {
                return const Center(child: Text("No Students Found"));
              }

              return GridView(
                shrinkWrap: true,
                padding: const EdgeInsets.all(12),
                physics: NeverScrollableScrollPhysics(),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                  childAspectRatio: 1,
                ),
                children: [
                  GestureDetector(
                    onTap: () => Get.to(() => AllStudentsView()),
                    child: Container(
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(20),
                        boxShadow: [
                          BoxShadow(color: Colors.black12, blurRadius: 10),
                        ],
                      ),
                      child: Text(
                        "Total Students \n${studentController.students.length}",
                        textAlign: TextAlign.center,
                        style: GoogleFonts.poppins(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                  GestureDetector(
                    onTap: () => Get.to(() => AdminCourseRequestScreen()),
                    child: Container(
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(20),
                        boxShadow: [
                          BoxShadow(color: Colors.black12, blurRadius: 10),
                        ],
                      ),
                      child: Text(
                        "Course Requsts \n${courseController.requests.length}",
                        textAlign: TextAlign.center,
                        style: GoogleFonts.poppins(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                  GestureDetector(
                    onTap: () => Get.to(() => AdminDeviceRequestsScreen()),
                    child: Container(
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(20),
                        boxShadow: [
                          BoxShadow(color: Colors.black12, blurRadius: 10),
                        ],
                      ),
                      child: Text(
                        "Device Change Requsts \n${deviceController.requests.length}",
                        textAlign: TextAlign.center,
                        style: GoogleFonts.poppins(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                ],
              );
            }),

            Text(
              "Courses",
              style: GoogleFonts.poppins(
                fontSize: 18,
                fontWeight: FontWeight.w500,
              ),
            ),
            const SizedBox(height: 10),

            Obx(
              () => ListView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: controller.courses.length,
                itemBuilder: (context, index) {
                  final course = controller.courses[index];
                  return GestureDetector(
                    onTap: () {
                      Get.to(
                        () => LecturesView(courseName: course.courseName),
                        arguments: course.courseName, // course document id
                      );
                    },
                    child: Card(
                      margin: EdgeInsets.only(bottom: 25),
                      shadowColor: Colors.grey.shade300,
                      elevation: 10,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Image.network(
                            controller.courses[index].thumbnailUrl,
                            height: 200,
                            fit: BoxFit.fill,
                            width: double.infinity,
                          ),
                          const SizedBox(height: 7),
                          Padding(
                            padding: EdgeInsets.symmetric(
                              vertical: 3.0,
                              horizontal: 8,
                            ),
                            child: Text(
                              course.courseName,
                              style: GoogleFonts.poppins(
                                fontSize: 16,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),

                          Padding(
                            padding: EdgeInsets.symmetric(
                              vertical: 3.0,
                              horizontal: 8,
                            ),
                            child: Text(
                              "Start Date: ${DateFormat('dd MMM yyyy').format(course.startDate.toDate())}",
                              style: GoogleFonts.poppins(fontSize: 14),
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
