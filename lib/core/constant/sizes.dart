import 'package:get/get.dart';

class AppSizes {
  AppSizes._();

  static bool get _isMobile => Get.width < 600;
  static bool get _isTablet => Get.width >= 600 && Get.width < 1000;

  // ===== Padding =====
  static double get xs => _isMobile ? 4 : 8;
  static double get sm => _isMobile ? 12 : 16;
  static double get md => _isMobile ? 16 : 24;
  static double get lg => _isMobile ? 20 : 32;
  static double get xl => _isMobile ? 32 : 48;

  // ===== Border Radius =====
  static double get radiusSm => 12;
  static double get radiusMd => 20;
  static double get radiusLg => _isMobile ? 20 : 28;

  // ===== Section Spacing =====
  static double get section => _isMobile ? 32 : 64;

  // ===== Icon sizes =====
  static double get iconSm => _isMobile ? 16 : 20;
  static double get iconMd => _isMobile ? 24 : 28;
  static double get iconLg => _isMobile ? 30 : 36;
}
