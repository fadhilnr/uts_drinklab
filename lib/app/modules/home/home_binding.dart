import 'package:get/get.dart';
import 'home_controller.dart';
import '../../controllers/favorite_controller.dart';

class HomeBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<HomeController>(() => HomeController());
    // Use Get.put with permanent: true to ensure FavoriteController persists
    if (!Get.isRegistered<FavoriteController>()) {
      Get.put<FavoriteController>(FavoriteController(), permanent: true);
    }
  }
}