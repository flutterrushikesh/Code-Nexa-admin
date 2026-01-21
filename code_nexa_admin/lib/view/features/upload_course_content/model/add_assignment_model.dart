import 'package:cloud_firestore/cloud_firestore.dart';

class AssignmentModel {
  final String title;
  final String pdfUrl;
  final Timestamp createdAt;

  AssignmentModel({
    required this.title,
    required this.pdfUrl,
    required this.createdAt,
  });

  Map<String, dynamic> toJson() => {
    'title': title,
    'pdfUrl': pdfUrl,
    'createdAt': createdAt,
  };
}
