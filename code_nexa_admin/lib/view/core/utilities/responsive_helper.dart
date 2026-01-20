import 'package:flutter/material.dart';

class ResponsiveHelper {
  static bool isMobile(BuildContext context) =>
      MediaQuery.of(context).size.width < 600;

  static bool isTablet(BuildContext context) =>
      MediaQuery.of(context).size.width >= 600 &&
      MediaQuery.of(context).size.width < 1024;

  static bool isWeb(BuildContext context) =>
      MediaQuery.of(context).size.width >= 1024;

  static int gridCount(BuildContext context) {
    if (isWeb(context)) return 4;
    if (isTablet(context)) return 3;
    return 2;
  }

  static double titleSize(BuildContext context) {
    if (isWeb(context)) return 22;
    if (isTablet(context)) return 20;
    return 18;
  }
}
