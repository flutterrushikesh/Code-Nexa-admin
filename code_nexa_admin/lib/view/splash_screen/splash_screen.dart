import 'package:code_nexa_admin/view/core/theme/app_colors.dart';
import 'package:code_nexa_admin/view/features/home_screen/view/home_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

class AdminSplashScreen extends StatelessWidget {
  const AdminSplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    Future.delayed(const Duration(seconds: 3), () {
      Get.offAll(() => const AdminHomeView());
    });
    return Scaffold(
      backgroundColor: AppColors.scaffoldBg, // soft amber
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // APP NAME
            Text(
              "CodeNexa",
              style: GoogleFonts.poppins(
                fontSize: 40,
                fontWeight: FontWeight.w500,
                color: AppColors.textPrimary,
                letterSpacing: 1.2,
              ),
            ),

            const SizedBox(height: 10),

            // CREATIVE DIVIDER
            Container(
              width: 90,
              height: 3,
              decoration: BoxDecoration(
                color: AppColors.warning,
                borderRadius: BorderRadius.circular(4),
              ),
            ),

            const SizedBox(height: 10),

            // SUBTITLE
            Text(
              "ADMIN PANEL",
              style: GoogleFonts.inter(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: AppColors.textPrimary,
                letterSpacing: 2,
              ),
            ),

            const SizedBox(height: 50),

            // LOADING INDICATOR
            const SizedBox(
              width: 26,
              height: 26,
              child: CircularProgressIndicator(
                strokeWidth: 2,
                color: AppColors.textPrimary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
