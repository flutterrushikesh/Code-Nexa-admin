import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class LectureController extends GetxController {
  late String courseId;

  final lectureNameController = TextEditingController();
  final videoLinkController = TextEditingController();

  final lectures = <Map<String, dynamic>>[].obs;
  final isSaving = false.obs;

  final _firestore = FirebaseFirestore.instance;

  @override
  void onInit() {
    super.onInit();
    courseId = Get.arguments; // course document id
    fetchLectures();
  }

  /// 🔁 Realtime fetch
  void fetchLectures() {
    _firestore
        .collection("courses")
        .doc(courseId)
        .collection("lectures")
        .orderBy("createdAt", descending: false)
        .snapshots()
        .listen((snapshot) {
          lectures.value = snapshot.docs.map((e) => e.data()).toList();
        });
  }

  /// 💾 Save lecture
  Future<void> saveLecture() async {
    if (lectureNameController.text.isEmpty ||
        videoLinkController.text.isEmpty) {
      Get.snackbar("Error", "All fields required");
      return;
    }

    try {
      isSaving.value = true;
      await _firestore
          .collection("courses")
          .doc(courseId)
          .collection("lectures")
          .add({
            "lectureName": lectureNameController.text.trim(),
            "videoLink": videoLinkController.text.trim(),
            "createdAt": Timestamp.now(),
            "expiresAt": Timestamp.fromDate(
              DateTime.now().add(const Duration(hours: 24)),
            ),
          });

      // await _firestore
      //     .collection("courses")
      //     .doc(courseId)
      //     .collection("lectures")
      //     .add({
      //       "lectureName": lectureNameController.text.trim(),
      //       "videoLink": videoLinkController.text.trim(),
      //       "createdAt": Timestamp.now(),
      //     });

      lectureNameController.clear();
      videoLinkController.clear();

      Get.back(); // close bottomsheet
      Get.snackbar("Success", "Lecture added");
    } finally {
      isSaving.value = false;
    }
  }
}
