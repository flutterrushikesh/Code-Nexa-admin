import 'package:get/get.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../model/student_analytics_model.dart';

class AnalyticsGetxController extends GetxController {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  var students = <StudentAnalyticsModel>[].obs;
  var isLoading = false.obs;

  void init(String courseId) {
    fetchStudents(courseId);
  }

  Future<void> fetchStudents(String courseId) async {
    try {
      isLoading.value = true;

      final snapshot = await _firestore
          .collection('courses')
          .doc(courseId)
          .collection('analytics')
          .get();

      students.value = snapshot.docs
          .map((e) => StudentAnalyticsModel.fromDoc(e))
          .toList();
    } catch (e) {
      print("ERROR: $e");
    } finally {
      isLoading.value = false;
    }
  }
}
