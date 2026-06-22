import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:get/get.dart';

import '../model/admin_course_request_model.dart';

class AdminCourseRequestController extends GetxController {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  RxList<AdminCourseRequestModel> requests = <AdminCourseRequestModel>[].obs;

  RxBool isLoading = true.obs;

  @override
  void onInit() {
    super.onInit();
    fetchPendingRequests();
  }

  /// 📥 Fetch pending requests
  Future<void> fetchPendingRequests() async {
    try {
      isLoading.value = true;

      final snapshot = await _firestore
          .collection('course_requests')
          .where('status', isEqualTo: 'pending')
          // .orderBy('createdAt', descending: false)
          .get();

      requests.value = snapshot.docs
          .map((doc) => AdminCourseRequestModel.fromMap(doc.data()))
          .toList();
    } catch (e) {
      Get.snackbar("Error", "Failed to load requests");
    } finally {
      isLoading.value = false;
    }
  }

  /// ✅ Approve request
  Future<void> approveRequest(AdminCourseRequestModel request) async {
    try {
      // 1️⃣ Update request status
      await _firestore
          .collection('course_requests')
          .doc(request.requestId)
          .update({'status': 'approved'});

      // 2️⃣ Add course to student myCourses
      await _firestore
          .collection('students')
          .doc(request.studentId)
          .collection('myCourses')
          .doc(request.courseId)
          .set({
            'courseId': request.courseId,
            'courseName': request.courseName,
            'startDate': Timestamp.now(),
          });

      // 3️⃣ Remove from local list
      requests.removeWhere((r) => r.requestId == request.requestId);
      FirebaseFirestore.instance
          .collection('courses')
          .doc(request.courseId)
          .collection('analytics')
          .doc(request.studentId)
          .set({
            "studentName": request.studentName,

            "totalQuizScore": 0,

            "lastSeen": DateTime.now(),
          }, SetOptions(merge: true));

      Get.snackbar("Approved", "Course assigned to student");
    } catch (e) {
      Get.snackbar("Error", "Approval failed");
    }
  }

  /// ❌ Reject request
  Future<void> rejectRequest(AdminCourseRequestModel request) async {
    try {
      await _firestore
          .collection('course_requests')
          .doc(request.requestId)
          .update({'status': 'rejected'});

      requests.removeWhere((r) => r.requestId == request.requestId);

      Get.snackbar("Rejected", "Request rejected");
    } catch (e) {
      Get.snackbar("Error", "Rejection failed");
    }
  }
}
