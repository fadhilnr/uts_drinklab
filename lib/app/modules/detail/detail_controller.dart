import 'package:get/get.dart';
import '../../data/models/drink_model.dart';

class DetailController extends GetxController {
  late Rx<DrinkModel> drink;

  @override
  void onInit() {
    super.onInit();
    drink = (Get.arguments as DrinkModel).obs;
  }
}