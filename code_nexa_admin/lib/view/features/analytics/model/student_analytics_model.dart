import 'package:cloud_firestore/cloud_firestore.dart';

class StudentAnalyticsModel {
  final String studentName;
  final int totalQuizScore;
  final Timestamp lastSeen;
  final String studentId;

  StudentAnalyticsModel({
    required this.studentId,
    required this.studentName,
    required this.totalQuizScore,
    required this.lastSeen,
  });

  factory StudentAnalyticsModel.fromDoc(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;

    return StudentAnalyticsModel(
      studentId: doc.id,
      studentName: data['studentName'] ?? "Unknown Student",
      totalQuizScore: data['totalQuizScore'] ?? 0,
      lastSeen: data['lastSeen'] ?? Timestamp.now(),
    );
  }
}
