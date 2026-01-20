import 'package:code_nexa_admin/view/features/home_screen/controller/admin_home_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

void showAddCourseBottomSheet() {
  final controller = Get.find<AdminHomeController>();

  Get.bottomSheet(
    Container(
      padding: const EdgeInsets.all(16),
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Add New Course",
            style: GoogleFonts.poppins(
              fontSize: 18,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 16),

          /// Course Name
          TextField(
            controller: controller.courseNameController,
            decoration: InputDecoration(
              labelText: "Course Name",
              labelStyle: GoogleFonts.poppins(
                fontSize: 14,
                fontWeight: FontWeight.w500,
              ),
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 12),

          /// Start Date
          Obx(
            () => ListTile(
              contentPadding: EdgeInsets.zero,
              title: Text(
                "Start Date",
                style: GoogleFonts.poppins(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                ),
              ),
              subtitle: Text(
                controller.selectedDate.value.toString().split(" ")[0],
                style: GoogleFonts.poppins(fontSize: 13),
              ),
              trailing: const Icon(Icons.calendar_today),
              onTap: controller.pickStartDate,
            ),
          ),

          const SizedBox(height: 16),

          /// Save Button
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              style: ButtonStyle(
                backgroundColor: WidgetStatePropertyAll(Color(0xFF2D3C59)),
              ),
              onPressed: controller.saveCourse,
              child: Text(
                "Save Course",
                style: GoogleFonts.poppins(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  color: Colors.white,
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
