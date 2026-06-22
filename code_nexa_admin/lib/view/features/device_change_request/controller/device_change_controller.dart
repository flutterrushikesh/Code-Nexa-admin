import 'package:code_nexa_admin/view/features/device_change_request/model/device_change_model.dart';
import 'package:get/get.dart';

import '../services/device_change_service.dart';

class AdminDeviceRequestController extends GetxController {
  final DeviceChangeService _service = DeviceChangeService();

  RxList<DeviceChangeRequestModel> requests = <DeviceChangeRequestModel>[].obs;

  @override
  void onInit() {
    super.onInit();
    _service.fetchPendingRequests().listen((snapshot) {
      requests.value = snapshot.docs
          .map((e) => DeviceChangeRequestModel.fromDoc(e))
          .toList();
    });
  }

  Future<void> approve(DeviceChangeRequestModel req) async {
    await _service.approveRequest(
      requestId: req.id,
      studentId: req.studentId,
      newDeviceId: req.newDeviceId,
    );
  }

  Future<void> reject(DeviceChangeRequestModel req, String reason) async {
    await _service.rejectRequest(requestId: req.id, reason: reason);
  }
}
