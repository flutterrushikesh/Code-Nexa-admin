import 'package:code_nexa_admin/view/features/home_screen/controller/admin_home_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

void showAddCourseBottomSheet() {
  final controller = Get.find<AdminHomeController>();

  Get.bottomSheet(
    SingleChildScrollView(
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(Get.context!).viewInsets.bottom,
      ),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// Title
            Text(
              "Add New Course",
              style: GoogleFonts.poppins(
                fontSize: 18,
                fontWeight: FontWeight.w500,
              ),
            ),

            const SizedBox(height: 16),

            /// 🔥 Thumbnail Picker
            Obx(
              () => GestureDetector(
                onTap: controller.pickThumbnail,
                child: Container(
                  height: 140,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: Colors.grey.shade200,
                    borderRadius: BorderRadius.circular(14),
                    image: controller.thumbnailFile.value != null
                        ? DecorationImage(
                            image: FileImage(controller.thumbnailFile.value!),
                            fit: BoxFit.cover,
                          )
                        : null,
                  ),
                  child: controller.thumbnailFile.value == null
                      ? Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Icon(
                              Icons.image_outlined,
                              size: 40,
                              color: Colors.grey,
                            ),
                            const SizedBox(height: 8),
                            Text(
                              "Add Course Thumbnail",
                              style: GoogleFonts.poppins(
                                fontSize: 13,
                                color: Colors.grey,
                              ),
                            ),
                          ],
                        )
                      : Align(
                          alignment: Alignment.topRight,
                          child: Padding(
                            padding: const EdgeInsets.all(8),
                            child: Container(
                              padding: const EdgeInsets.all(4),
                              decoration: const BoxDecoration(
                                color: Colors.black54,
                                shape: BoxShape.circle,
                              ),
                              child: const Icon(
                                Icons.edit,
                                size: 16,
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ),
                ),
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
                border: const OutlineInputBorder(),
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

            const SizedBox(height: 20),

            /// Save Button
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ButtonStyle(
                  backgroundColor: const WidgetStatePropertyAll(
                    Color(0xFF2D3C59),
                  ),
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
    ),
    isScrollControlled: true,
  );
}
