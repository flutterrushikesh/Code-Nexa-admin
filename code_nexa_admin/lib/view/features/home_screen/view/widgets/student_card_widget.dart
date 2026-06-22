import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class StudentCard extends StatelessWidget {
  final dynamic student; // StudentModel

  const StudentCard({super.key, required this.student});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: const [
          BoxShadow(color: Colors.black12, blurRadius: 6, offset: Offset(0, 4)),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          /// Name
          Text(
            student.name,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
          ),

          const SizedBox(height: 6),

          /// Email
          Text(
            student.email,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(fontSize: 12, color: Colors.grey),
          ),

          const SizedBox(height: 6),

          /// Phone
          Text("📞 ${student.phone}", style: const TextStyle(fontSize: 13)),

          const Spacer(),

          /// Email Verified Badge
          Align(
            alignment: Alignment.centerLeft,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(
                color: student.emailVerified
                    ? Colors.green.shade100
                    : Colors.red.shade100,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                student.emailVerified ? "Verified" : "Not Verified",
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w500,
                  color: student.emailVerified ? Colors.green : Colors.red,
                ),
              ),
            ),
          ),

          const SizedBox(height: 6),

          /// Joined Date
          Text(
            "Joined: ${DateFormat('dd MMM yyyy').format(student.createdAt)}",
            style: const TextStyle(fontSize: 11, color: Colors.grey),
          ),
        ],
      ),
    );
  }
}
