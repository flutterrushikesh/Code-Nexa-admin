import 'package:code_nexa_admin/view/custom_widgets/coustomize_appbar.dart';
import 'package:code_nexa_admin/view/features/device_change_request/controller/device_change_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

class AdminDeviceRequestsScreen extends StatelessWidget {
  final AdminDeviceRequestController controller = Get.find();
  AdminDeviceRequestsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(title: "Device Requests"),
      body: Obx(() {
        if (controller.requests.isEmpty) {
          return Center(child: Text("No pending requests"));
        }

        return ListView.builder(
          itemCount: controller.requests.length,
          itemBuilder: (context, index) {
            final req = controller.requests[index];
            return Card(
              elevation: 2,
              margin: const EdgeInsets.only(bottom: 12),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              child: Padding(
                padding: const EdgeInsets.all(14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    /// Course name
                    Text(
                      "Student Name: ${req.studentName}",
                      style: GoogleFonts.poppins(
                        fontSize: 17,
                        fontWeight: FontWeight.w600,
                      ),
                    ),

                    const SizedBox(height: 6),

                    /// Student name
                    Text(
                      "Reason: ${req.reason}",
                      style: GoogleFonts.poppins(
                        fontSize: 14,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                    const SizedBox(height: 4),

                    /// Action buttons
                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        TextButton(
                          onPressed: () {
                            final reasonCtrl = TextEditingController();
                            Get.defaultDialog(
                              title: "Reject",
                              content: TextField(
                                controller: reasonCtrl,
                                decoration: const InputDecoration(
                                  hintText: "Reject reason",
                                ),
                              ),
                              textConfirm: "Reject",
                              onConfirm: () {
                                controller.reject(req, reasonCtrl.text.trim());
                                Get.back();
                              },
                            );
                          },
                          child: const Text(
                            "Reject",
                            style: TextStyle(color: Colors.red),
                          ),
                        ),
                        const SizedBox(width: 8),
                        ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color.fromARGB(
                              255,
                              21,
                              152,
                              25,
                            ),
                          ),
                          onPressed: () => controller.approve(req),
                          child: Text(
                            "Approve",
                            style: GoogleFonts.poppins(color: Colors.white),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            );
            // return Card(
            //   child: ListTile(
            //     title: Text("Student: ${req.studentId}"),
            //     subtitle: Text("Reason: ${req.reason}"),
            //     trailing: Row(
            //       mainAxisSize: MainAxisSize.min,
            //       children: [
            //         IconButton(
            //           icon: const Icon(Icons.check, color: Colors.green),
            //           onPressed: () => controller.approve(req),
            //         ),
            //         IconButton(
            //           icon: const Icon(Icons.close, color: Colors.red),
            //
            // ),
            //       ],
            //     ),
            //   ),
            // );
          },
        );
      }),
    );
  }
}
