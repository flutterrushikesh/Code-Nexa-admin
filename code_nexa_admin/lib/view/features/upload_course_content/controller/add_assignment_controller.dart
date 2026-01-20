import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:file_picker/file_picker.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class AddAssignmentController extends GetxController {
  late String courseId;

  final titleController = TextEditingController();
  Rx<File?> pdfFile = Rx<File?>(null);
  RxBool isUploading = false.obs;

  final _storage = FirebaseStorage.instance;
  final _firestore = FirebaseFirestore.instance;

  @override
  void onInit() {
    super.onInit();
    courseId = Get.arguments; // course document id
  }

  /// 📄 Pick PDF
  Future<void> pickPdf() async {
    final result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['pdf'],
    );

    if (result != null && result.files.single.path != null) {
      pdfFile.value = File(result.files.single.path!);
    }
  }

  /// ☁ Upload Assignment
  Future<void> uploadAssignment() async {
    if (titleController.text.isEmpty || pdfFile.value == null) {
      Get.snackbar("Error", "Title & PDF required");
      return;
    }

    try {
      isUploading.value = true;

      final fileName = "${DateTime.now().millisecondsSinceEpoch}.pdf";

      final ref = _storage.ref().child("assignments/$courseId/$fileName");

      await ref.putFile(pdfFile.value!);

      final pdfUrl = await ref.getDownloadURL();

      await _firestore
          .collection("courses")
          .doc(courseId)
          .collection("assignments")
          .add({
            "title": titleController.text.trim(),
            "pdfUrl": pdfUrl,
            "createdAt": Timestamp.now(),
          });

      Get.back();
      Get.snackbar("Success", "Assignment uploaded successfully");
    } catch (e) {
      Get.snackbar("Error", e.toString());
    } finally {
      isUploading.value = false;
    }
  }
}
