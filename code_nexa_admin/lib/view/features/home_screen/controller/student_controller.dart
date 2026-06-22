import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:code_nexa_admin/view/features/home_screen/model/student_model.dart';
import 'package:get/get.dart';

class StudentController extends GetxController {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  RxList<StudentModel> students = <StudentModel>[].obs;
  RxBool isLoading = true.obs;

  @override
  void onInit() {
    super.onInit();
    fetchStudents();
  }

  void fetchStudents() {
    _firestore.collection('students').snapshots().listen((snapshot) {
      students.value = snapshot.docs
          .map((doc) => StudentModel.fromMap(doc.data()))
          .toList();

      isLoading.value = false;
    });
  }
}
