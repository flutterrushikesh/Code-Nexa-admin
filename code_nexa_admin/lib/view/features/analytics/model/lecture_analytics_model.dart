import 'package:cloud_firestore/cloud_firestore.dart';

class LectureAnalyticsModel {
  final String studentId;
  final int quizScore;
  final int watchTime;
  final String studentName;
  final Timestamp lastSeen;

  LectureAnalyticsModel({
    required this.studentId,
    required this.quizScore,
    required this.watchTime,
    required this.lastSeen,
    required this.studentName,
  });

  factory LectureAnalyticsModel.fromDoc(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;

    return LectureAnalyticsModel(
      studentId: doc.id,
      studentName: data['studentName'] ?? "Unknown",
      quizScore: data['quizScore'] ?? 0,
      watchTime: data['watchTime'] ?? 0,
      lastSeen: data['lastSeen'] ?? Timestamp.now(),
    );
  }
}
