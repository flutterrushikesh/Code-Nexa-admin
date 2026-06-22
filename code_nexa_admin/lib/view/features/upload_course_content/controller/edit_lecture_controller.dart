import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:get/get.dart';

class EditLectureController extends GetxController {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  Future<void> updateLectureVideo({
    required String courseId,
    required String lectureId,
    required String newLink,
  }) async {
    DateTime newExpiry = DateTime.now().add(const Duration(hours: 24));

    await _firestore
        .collection('courses')
        .doc(courseId)
        .collection('lectures')
        .doc(lectureId)
        .update({"videoLink": newLink, "expiresAt": newExpiry});
  }
}
