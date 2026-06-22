import 'package:cloud_firestore/cloud_firestore.dart';

class AssignmentModel {
  final String title;
  final String pdfUrl;
  final Timestamp createdAt;
  final String lectureId;

  AssignmentModel({
    required this.title,
    required this.pdfUrl,
    required this.lectureId,
    required this.createdAt,
  });

  Map<String, dynamic> toJson() => {
    'title': title,
    'pdfUrl': pdfUrl,
    'lecture id': lectureId,
    'createdAt': createdAt,
  };
}
