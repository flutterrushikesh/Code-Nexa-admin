import 'package:cloud_firestore/cloud_firestore.dart';

class DeviceChangeService {
  final _firestore = FirebaseFirestore.instance;

  Stream<QuerySnapshot> fetchPendingRequests() {
    return _firestore
        .collection('deviceChangeRequests')
        .where('status', isEqualTo: 'pending')
        .snapshots();
  }

  Future<void> submitRequest({
    required String studentId,
    required String oldDeviceId,
    required String newDeviceId,
    required String reason,
  }) async {
    await _firestore.collection('deviceChangeRequests').add({
      'studentId': studentId,
      'oldDeviceId': oldDeviceId,
      'newDeviceId': newDeviceId,
      'reason': reason,
      'status': 'pending',
      'requestedAt': FieldValue.serverTimestamp(),
    });
  }

  Future<void> approveRequest({
    required String requestId,
    required String studentId,
    required String newDeviceId,
  }) async {
    final batch = _firestore.batch();

    final studentRef = _firestore.collection('students').doc(studentId);
    final requestRef = _firestore
        .collection('deviceChangeRequests')
        .doc(requestId);

    batch.update(studentRef, {'deviceId': newDeviceId});

    batch.update(requestRef, {
      'status': 'approved',
      'approvedAt': FieldValue.serverTimestamp(),
    });

    await batch.commit();
  }

  Future<void> rejectRequest({
    required String requestId,
    required String reason,
  }) async {
    await _firestore.collection('deviceChangeRequests').doc(requestId).update({
      'status': 'rejected',
      'rejectReason': reason,
      'rejectedAt': FieldValue.serverTimestamp(),
    });
  }
}
