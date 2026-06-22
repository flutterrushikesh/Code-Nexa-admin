import 'dart:developer';

import 'package:cloud_firestore/cloud_firestore.dart';

class DeviceChangeRequestModel {
  final String id;
  final String studentId;
  final String oldDeviceId;
  final String newDeviceId;
  final String reason;
  final String status;
  final String studentName;
  final Timestamp requestedAt;
  final String? rejectReason;

  DeviceChangeRequestModel({
    required this.id,
    required this.studentId,
    required this.oldDeviceId,
    required this.newDeviceId,
    required this.reason,
    required this.status,
    required this.requestedAt,
    required this.studentName,
    this.rejectReason,
  });

  factory DeviceChangeRequestModel.fromDoc(QueryDocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    log("STUDENT NAME ${data['student name']}");
    return DeviceChangeRequestModel(
      id: doc.id,
      studentId: data['studentId'],
      oldDeviceId: data['oldDeviceId'],
      newDeviceId: data['newDeviceId'],
      reason: data['reason'],
      status: data['status'],
      requestedAt: data['requestedAt'],
      studentName: data['student name'],
      rejectReason: data['rejectReason'],
    );
  }
}
