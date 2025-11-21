import 'package:get/get.dart';
import 'all_menu_controller.dart';

class AllMenuBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<AllMenuController>(() => AllMenuController());
  }
}