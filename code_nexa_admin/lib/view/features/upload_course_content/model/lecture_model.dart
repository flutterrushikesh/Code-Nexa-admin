import 'dart:developer';

import 'package:cloud_firestore/cloud_firestore.dart';

class LectureModel {
  final String lectureId;
  final String lectureName;
  final String videoUrl;
  final Timestamp expiresAt; // 🔥 new field

  LectureModel({
    required this.lectureId,
    required this.lectureName,
    required this.videoUrl,
    required this.expiresAt,
  });

  /// Firestore → Model
  factory LectureModel.fromFirestore(
    DocumentSnapshot<Map<String, dynamic>> doc,
  ) {
    final data = doc.data()!;
    log(doc.id);
    return LectureModel(
      lectureId: doc.id, // auto-generated ID
      lectureName: data['lectureName'] ?? '',
      videoUrl: data['videoLink'] ?? '',
      expiresAt: data['expiresAt'] ?? Timestamp.now(),
    );
  }

  /// Model → Firestore
  Map<String, dynamic> toJson() {
    return {
      'lectureName': lectureName,
      'videoUrl': videoUrl,
      'expiresAt': expiresAt,
    };
  }
}
