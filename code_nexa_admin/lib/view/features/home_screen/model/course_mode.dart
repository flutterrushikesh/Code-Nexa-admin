import 'package:cloud_firestore/cloud_firestore.dart';

class CourseModel {
  final String id;
  final String name;
  final DateTime startDate;

  CourseModel({required this.id, required this.name, required this.startDate});

  Map<String, dynamic> toMap() {
    return {'name': name, 'startDate': startDate, 'createdAt': DateTime.now()};
  }

  factory CourseModel.fromMap(String id, Map<String, dynamic> map) {
    return CourseModel(
      id: id,
      name: map['name'],
      startDate: (map['startDate'] as Timestamp).toDate(),
    );
  }
}
