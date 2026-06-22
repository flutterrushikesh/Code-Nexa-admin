import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:get/get.dart';

class DeviceRequestStatusController extends GetxController {
  final String studentId;

  DeviceRequestStatusController(this.studentId);

  @override
  void onInit() {
    super.onInit();
    FirebaseFirestore.instance
        .collection('deviceChangeRequests')
        .where('studentId', isEqualTo: studentId)
        .orderBy('requestedAt', descending: true)
        .limit(1)
        .snapshots()
        .listen((snapshot) {
          if (snapshot.docs.isEmpty) return;

          final data = snapshot.docs.first.data();

          if (data['status'] == 'approved') {
            Get.snackbar("Approved", "You can now login on new device");
          } else if (data['status'] == 'rejected') {
            Get.snackbar(
              "Rejected",
              data['rejectReason'] ?? "Request rejected",
            );
          }
        });
  }
}
