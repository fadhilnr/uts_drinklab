import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

class FavoriteController extends GetxController {
  final _storage = GetStorage();
  final RxList<String> favoriteIds = <String>[].obs; // Changed from _favoriteIds

  @override
  void onInit() {
    super.onInit();
    _loadFavorites();
  }

  void _loadFavorites() {
    final favorites = _storage.read<List>('favorites');
    if (favorites != null) {
      favoriteIds.value = favorites.cast<String>();
    }
  }

  void _saveFavorites() {
    _storage.write('favorites', favoriteIds);
  }

  bool isFavorite(String drinkId) {
    return favoriteIds.contains(drinkId);
  }

  void toggleFavorite(String drinkId) {
    if (favoriteIds.contains(drinkId)) {
      favoriteIds.remove(drinkId);
    } else {
      favoriteIds.add(drinkId);
    }
    _saveFavorites();
  }
}