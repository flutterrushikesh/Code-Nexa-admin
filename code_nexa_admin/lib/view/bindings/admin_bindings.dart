import 'package:code_nexa_admin/view/features/home_screen/controller/admin_home_controller.dart';
import 'package:code_nexa_admin/view/features/home_screen/controller/student_controller.dart';

import 'package:get/get.dart';

class AdminHomeBinding extends Bindings {
  @override
  void dependencies() {
    Get.put<StudentController>(StudentController());
    Get.put<AdminHomeController>(AdminHomeController());
  }
}
