import 'dart:developer';
import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:code_nexa_admin/view/features/home_screen/model/course_model.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';

class AdminHomeController extends GetxController {
  /// Text Controllers
  final courseNameController = TextEditingController();

  /// Date
  Rx<DateTime> selectedDate = DateTime.now().obs;

  RxList<CourseModel> courses = <CourseModel>[].obs;

  /// Thumbnail
  final ImagePicker _picker = ImagePicker();
  Rx<File?> thumbnailFile = Rx<File?>(null);

  /// Loading
  RxBool isSaving = false.obs;

  @override
  void onInit() {
    super.onInit();
    fetchCourses();
  }

  Future<void> fetchCourses() async {
    final snapshot = await FirebaseFirestore.instance
        .collection('courses')
        .orderBy('createdAt', descending: false)
        .get();

    courses.value = snapshot.docs
        .map((doc) => CourseModel.fromMap(doc.data()))
        .toList();
  }

  /// 📅 Pick start date
  Future<void> pickStartDate() async {
    final picked = await showDatePicker(
      context: Get.context!,
      initialDate: selectedDate.value,
      firstDate: DateTime.now(),
      lastDate: DateTime(2035),
    );

    if (picked != null) {
      selectedDate.value = picked;
    }
  }

  /// 📷 Pick thumbnail
  Future<void> pickThumbnail() async {
    final XFile? image = await _picker.pickImage(source: ImageSource.gallery);

    if (image != null) {
      thumbnailFile.value = File(image.path);
    }
  }

  /// ☁️ Upload thumbnail
  Future<String> _uploadThumbnail(String courseId) async {
    final ref = FirebaseStorage.instance
        .ref()
        .child("course_thumbnails")
        .child("$courseId.jpg");

    await ref.putFile(thumbnailFile.value!);
    return await ref.getDownloadURL();
  }

  Future<void> saveCourse() async {
    try {
      if (courseNameController.text.trim().isEmpty) {
        Get.snackbar("Error", "Course name required");
        return;
      }

      if (thumbnailFile.value == null) {
        Get.snackbar("Error", "Please add course thumbnail");
        return;
      }

      isSaving.value = true;

      final courseId = DateTime.now().millisecondsSinceEpoch.toString();

      final thumbnailUrl = await _uploadThumbnail(courseId);

      CourseModel course = CourseModel(
        courseId: courseNameController.text.trim(),
        courseName: courseNameController.text.trim(),
        thumbnailUrl: thumbnailUrl,
        startDate: Timestamp.fromDate(selectedDate.value),
        createdAt: Timestamp.now(),
      );

      /// 🔥 SAVE TO FIRESTORE
      await FirebaseFirestore.instance
          .collection('courses')
          .doc(courseNameController.text.trim())
          .set(course.toMap());

      /// 🔥 UPDATE UI IMMEDIATELY
      courses.insert(0, course); // latest on top

      /// RESET
      courseNameController.clear();
      thumbnailFile.value = null;
      selectedDate.value = DateTime.now();

      Get.back(); // close bottom sheet
      Get.snackbar("Success", "Course created successfully");
    } catch (e) {
      log("Error, ${e}");

      Get.snackbar("Error", "Failed to create course");
    } finally {
      isSaving.value = false;
    }
  }

  @override
  void onClose() {
    courseNameController.dispose();
    super.onClose();
  }
}
