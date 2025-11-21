import 'package:get/get.dart';
import '../../data/models/drink_model.dart';
import '../../data/services/drink_service.dart';
import '../../controllers/favorite_controller.dart';

class FavoritePageController extends GetxController {
  final favoriteController = Get.find<FavoriteController>();
  final RxList<DrinkModel> favoriteDrinks = <DrinkModel>[].obs;

  @override
  void onInit() {
    super.onInit();
    _loadFavoriteDrinks();
    
    // Listen to favorite changes
    ever(favoriteController.favoriteIds, (_) {
      _loadFavoriteDrinks();
    });
  }

  void _loadFavoriteDrinks() {
    final allDrinks = DrinkService.getAllDrinks();
    favoriteDrinks.value = allDrinks
        .where((drink) => favoriteController.isFavorite(drink.id))
        .toList();
  }
  
  @override
  void refresh() {
    _loadFavoriteDrinks();
  }
}