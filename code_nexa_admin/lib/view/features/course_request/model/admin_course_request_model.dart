import 'package:cloud_firestore/cloud_firestore.dart';

class AdminCourseRequestModel {
  final String requestId;
  final String studentId;
  final String studentName;
  final String studentEmail;
  final String courseId;
  final String phoneno;
  final String courseName;
  final String status;
  final Timestamp createdAt;

  AdminCourseRequestModel({
    required this.requestId,
    required this.studentId,
    required this.studentName,
    required this.studentEmail,
    required this.courseId,
    required this.phoneno,
    required this.courseName,

    required this.status,
    required this.createdAt,
  });

  factory AdminCourseRequestModel.fromMap(Map<String, dynamic> map) {
    return AdminCourseRequestModel(
      requestId: map['requestId'],
      studentId: map['studentId'],

      studentName: map['studentName'],
      studentEmail: map['studentEmail'],
      courseId: map['courseId'],
      phoneno: map['studentPhone'],
      courseName: map['courseName'],
      status: map['status'],
      createdAt: map['createdAt'],
    );
  }
}
