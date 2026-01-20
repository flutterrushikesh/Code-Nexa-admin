import 'package:code_nexa_admin/view/features/home_screen/model/course_mode.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class AdminHomeController extends GetxController {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  var courses = <CourseModel>[].obs;

  final courseNameController = TextEditingController();
  var selectedDate = DateTime.now().obs;

  @override
  void onInit() {
    super.onInit();
    fetchCourses();
  }

  /// 📥 Fetch courses
  void fetchCourses() {
    _firestore.collection('courses').snapshots().listen((snapshot) {
      courses.value = snapshot.docs
          .map((doc) => CourseModel.fromMap(doc.id, doc.data()))
          .toList();
    });
  }

  /// 📅 Date Picker
  void pickStartDate() async {
    final picked = await showDatePicker(
      context: Get.context!,
      initialDate: DateTime.now(),
      firstDate: DateTime(2023),
      lastDate: DateTime(2030),
    );

    if (picked != null) {
      selectedDate.value = picked;
    }
  }

  /// ☁ Save to Firebase
  Future<void> saveCourse() async {
    if (courseNameController.text.isEmpty) {
      Get.snackbar("Error", "Course name required");
      return;
    }

    final course = CourseModel(
      id: '',
      name: courseNameController.text.trim(),
      startDate: selectedDate.value,
    );

    await _firestore
        .collection('courses')
        .doc(courseNameController.text.trim())
        .set(course.toMap());

    courseNameController.clear();
    selectedDate.value = DateTime.now();

    Get.back();
    Get.snackbar("Success", "Course added successfully");
  }
}
