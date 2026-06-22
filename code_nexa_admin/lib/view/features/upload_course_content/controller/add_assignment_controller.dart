// import 'dart:io';
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:file_picker/file_picker.dart';
// import 'package:firebase_storage/firebase_storage.dart';
// import 'package:cloud_firestore/cloud_firestore.dart';

// class AddAssignmentController extends GetxController {
//   late String courseId;

//   final titleController = TextEditingController();
//   Rx<File?> pdfFile = Rx<File?>(null);
//   RxBool isUploading = false.obs;

//   final _storage = FirebaseStorage.instance;
//   final _firestore = FirebaseFirestore.instance;

//   @override
//   void onInit() {
//     super.onInit();
//     courseId = Get.arguments; // course document id
//   }

//   /// 📄 Pick PDF
//   Future<void> pickPdf() async {
//     final result = await FilePicker.platform.pickFiles(
//       type: FileType.custom,
//       allowedExtensions: ['pdf'],
//     );

//     if (result != null && result.files.single.path != null) {
//       pdfFile.value = File(result.files.single.path!);
//     }
//   }

//   /// ☁ Upload Assignment
//   Future<void> uploadAssignment() async {
//     if (titleController.text.isEmpty || pdfFile.value == null) {
//       Get.snackbar("Error", "Title & PDF required");
//       return;
//     }

//     try {
//       isUploading.value = true;

//       final fileName = "${DateTime.now().millisecondsSinceEpoch}.pdf";

//       final ref = _storage.ref().child("assignments/$courseId/$fileName");

//       await ref.putFile(pdfFile.value!);

//       final pdfUrl = await ref.getDownloadURL();

//       await _firestore
//           .collection("courses")
//           .doc(courseId)
//           .collection("assignments")
//           .add({
//             "title": titleController.text.trim(),
//             "pdfUrl": pdfUrl,
//             "createdAt": Timestamp.now(),
//           });

//       Get.back();
//       Get.snackbar("Success", "Assignment uploaded successfully");
//     } catch (e) {
//       Get.snackbar("Error", e.toString());
//     } finally {
//       isUploading.value = false;
//     }
//   }
// }

import 'dart:io';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:code_nexa_admin/view/features/upload_course_content/model/add_assignment_model.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:get/get.dart';
import 'package:file_picker/file_picker.dart';

class AssignmentController extends GetxController {
  final String courseId;
  final String lectureId;

  AssignmentController({required this.courseId, required this.lectureId});

  var isLoading = false.obs;
  File? pdfFile;

  /// Pick PDF
  Future<void> pickPdf() async {
    final result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['pdf'],
    );

    if (result != null) {
      pdfFile = File(result.files.single.path!);
      update();
    }
  }

  /// Upload Assignment (🔥 auto lectureId)
  Future<void> uploadAssignment(String title) async {
    if (pdfFile == null) {
      Get.snackbar("Error", "Please select PDF");
      return;
    }

    try {
      isLoading.value = true;

      /// 1️⃣ Upload PDF → Storage
      final storageRef = FirebaseStorage.instance.ref(
        'assignments/$courseId/$lectureId/${DateTime.now().millisecondsSinceEpoch}.pdf',
      );

      await storageRef.putFile(pdfFile!);
      final pdfUrl = await storageRef.getDownloadURL();

      /// 2️⃣ Firestore save
      final assignment = AssignmentModel(
        title: title,
        pdfUrl: pdfUrl,
        lectureId: lectureId,
        createdAt: Timestamp.now(),
      );

      await FirebaseFirestore.instance
          .collection('courses')
          .doc(courseId) // 🔥 auto
          .collection('lectures')
          .doc(lectureId) // 🔥 auto generated
          .collection('assignments')
          .add(assignment.toJson());

      Get.back();
      Get.snackbar("Success", "Assignment uploaded");
    } catch (e) {
      Get.snackbar("Error", e.toString());
    } finally {
      isLoading.value = false;
    }
  }
}
