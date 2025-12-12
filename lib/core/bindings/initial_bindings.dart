import 'package:get/get.dart';
import 'package:yazdaan/theme/theme_controller.dart';

class InitialBindings extends Bindings {
  @override
  void dependencies() {
    Get.put<ThemeController>(ThemeController());
  }
}
