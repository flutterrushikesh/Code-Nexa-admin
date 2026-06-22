import 'package:code_nexa_admin/view/custom_widgets/coustomize_appbar.dart';
import 'package:code_nexa_admin/view/features/home_screen/controller/student_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

class AllStudentsView extends StatelessWidget {
  AllStudentsView({super.key});

  final StudentController controller = Get.find<StudentController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(title: "All Students"),

      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }

        if (controller.students.isEmpty) {
          return Center(
            child: Text("No Students Found", style: GoogleFonts.poppins()),
          );
        }

        return ListView.builder(
          padding: const EdgeInsets.all(12),
          itemCount: controller.students.length,
          itemBuilder: (context, index) {
            final student = controller.students[index];

            return Card(
              elevation: 10,
              margin: const EdgeInsets.only(bottom: 12),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
              ),
              child: ListTile(
                leading: CircleAvatar(
                  backgroundColor: Color(0xFF2D3C59),
                  child: Text(
                    student.name.isNotEmpty
                        ? student.name[0].toUpperCase()
                        : "?",
                    style: GoogleFonts.poppins(
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ),

                title: Text(
                  student.name,
                  style: GoogleFonts.poppins(
                    fontWeight: FontWeight.w500,
                    fontSize: 15,
                  ),
                ),

                subtitle: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      student.email,
                      style: GoogleFonts.poppins(
                        fontSize: 12,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      "📞 ${student.phone}",
                      style: GoogleFonts.poppins(
                        fontSize: 12,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ],
                ),

                trailing: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: student.emailVerified
                        ? const Color.fromARGB(255, 60, 169, 64)
                        : const Color.fromARGB(255, 187, 65, 77),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    student.emailVerified ? "Verified" : "Not Verified",
                    style: GoogleFonts.poppins(
                      fontSize: 11,
                      color: student.emailVerified
                          ? Colors.white
                          : Colors.white,
                    ),
                  ),
                ),

                onTap: () {
                  // future: student detail screen
                  // Get.to(() => StudentDetailView(), arguments: student);
                },
              ),
            );
          },
        );
      }),
    );
  }
}
