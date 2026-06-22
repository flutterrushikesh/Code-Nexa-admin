import 'package:get/get.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../model/lecture_analytics_model.dart';

class LectureAnalyticsController extends GetxController {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  var students = <LectureAnalyticsModel>[].obs;
  var isLoading = false.obs;

  void init(String courseId, String lectureId) {
    fetchLectureAnalytics(courseId, lectureId);
  }

  Future<void> fetchLectureAnalytics(String courseId, String lectureId) async {
    try {
      isLoading.value = true;

      final snapshot = await _firestore
          .collection('courses')
          .doc(courseId)
          .collection('lectures')
          .doc(lectureId)
          .collection('analytics')
          .get();

      students.value = snapshot.docs
          .map((e) => LectureAnalyticsModel.fromDoc(e))
          .toList();
    } catch (e) {
      print("ERROR: $e");
    } finally {
      isLoading.value = false;
    }
  }
}
