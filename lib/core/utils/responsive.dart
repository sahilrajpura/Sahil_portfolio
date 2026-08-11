import 'package:get/get.dart';

class ResponsiveText {
  ResponsiveText._();

  static double scale(double size) {
    final double width = Get.width;

    if (width < 600) {
      // Mobile
      return size * 0.82;
    } else if (width < 1100) {
      // Tablet
      return size * 1.0;
    } else {
      // Desktop / Web / macOS
      return size * 1.15;
    }
  }
}
