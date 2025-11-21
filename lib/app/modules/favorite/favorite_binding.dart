import 'package:get/get.dart';
import 'favorite_page_controller.dart';

class FavoriteBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<FavoritePageController>(() => FavoritePageController());
  }
}