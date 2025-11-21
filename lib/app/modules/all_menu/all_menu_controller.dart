import 'package:get/get.dart';
import '../../data/models/drink_model.dart';
import '../../data/services/drink_service.dart';

class AllMenuController extends GetxController {
  final RxString selectedCategory = 'Rekomendasi'.obs;
  final RxString searchQuery = ''.obs;
  final RxList<DrinkModel> drinks = <DrinkModel>[].obs;
  final RxList<DrinkModel> filteredDrinks = <DrinkModel>[].obs;

  // <-- make categories reactive
  final RxList<String> categories = <String>[].obs;

  @override
  void onInit() {
    super.onInit();
    categories.value = DrinkService.getCategories();
    _loadDrinks();
  }

  void _loadDrinks() {
    drinks.value = DrinkService.getAllDrinks();
    _filterDrinks();
  }

  void selectCategory(String category) {
    selectedCategory.value = category;
    _filterDrinks();
  }

  void updateSearchQuery(String query) {
    searchQuery.value = query;
    _filterDrinks();
  }

  void _filterDrinks() {
    List<DrinkModel> result = drinks.toList();

    if (selectedCategory.value != 'Rekomendasi') {
      result = result
          .where((drink) => drink.category == selectedCategory.value)
          .toList();
    }

    if (searchQuery.value.isNotEmpty) {
      result = result
          .where((drink) =>
              drink.name.toLowerCase().contains(searchQuery.value.toLowerCase()))
          .toList();
    }

    filteredDrinks.value = result;
  }
}
