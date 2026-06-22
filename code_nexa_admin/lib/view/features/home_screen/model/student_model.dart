import 'package:cloud_firestore/cloud_firestore.dart';

class StudentModel {
  final String uid;
  final String name;
  final String email;
  final String phone;
  final bool emailVerified;
  final DateTime createdAt;

  StudentModel({
    required this.uid,
    required this.name,
    required this.email,
    required this.phone,
    required this.emailVerified,
    required this.createdAt,
  });

  factory StudentModel.fromMap(Map<String, dynamic> data) {
    return StudentModel(
      uid: data['uid'] ?? '',
      name: data['name'] ?? '',
      email: data['email'] ?? '',
      phone: data['phone'] ?? '',
      emailVerified: data['emailVerified'] ?? false,
      createdAt: (data['createdAt'] as Timestamp).toDate(),
    );
  }
}
