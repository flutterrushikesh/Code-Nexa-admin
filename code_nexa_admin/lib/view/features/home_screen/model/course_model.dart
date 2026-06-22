import 'package:cloud_firestore/cloud_firestore.dart';

class CourseModel {
  final String courseId;
  final String courseName;
  final String thumbnailUrl;
  final Timestamp startDate;
  final Timestamp createdAt;

  CourseModel({
    required this.courseId,
    required this.courseName,
    required this.thumbnailUrl,
    required this.startDate,
    required this.createdAt,
  });

  Map<String, dynamic> toMap() {
    return {
      'courseId': courseId,
      'courseName': courseName,
      'thumbnailUrl': thumbnailUrl,
      'startDate': startDate,
      'createdAt': createdAt,
    };
  }

  factory CourseModel.fromMap(Map<String, dynamic> map) {
    return CourseModel(
      courseId: map['courseId'],
      courseName: map['courseName'],
      thumbnailUrl: map['thumbnailUrl'],
      startDate: map['startDate'],
      createdAt: map['createdAt'],
    );
  }
}
