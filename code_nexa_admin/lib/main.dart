import 'package:code_nexa_admin/firebase_options.dart';
import 'package:code_nexa_admin/view/bindings/admin_bindings.dart';
import 'package:code_nexa_admin/view/splash_screen/splash_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:firebase_core/firebase_core.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      home: AdminSplashScreen(),
      initialBinding: AdminHomeBinding(),
      debugShowCheckedModeBanner: false,
    );
  }
}
