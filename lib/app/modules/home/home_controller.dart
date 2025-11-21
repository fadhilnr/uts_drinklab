import 'package:get/get.dart';
import '../../data/models/drink_model.dart';
import '../../data/services/drink_service.dart';

class HomeController extends GetxController {
  final RxString selectedCategory = 'Rekomendasi'.obs;
  final RxString searchQuery = ''.obs;
  final RxList<DrinkModel> drinks = <DrinkModel>[].obs;
  final RxList<DrinkModel> filteredDrinks = <DrinkModel>[].obs;
  final RxList<DrinkModel> popularDrinks = <DrinkModel>[].obs;
  final RxInt currentCarouselIndex = 0.obs;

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
    _loadPopularDrinks();
  }

  void _loadPopularDrinks() {
    final allDrinks = List<DrinkModel>.from(drinks);
    allDrinks.sort((a, b) => b.rating.compareTo(a.rating));
    popularDrinks.value = allDrinks.take(5).toList();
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
    if (selectedCategory.value == 'Rekomendasi') {
      filteredDrinks.value = List.from(drinks);
    } else {
      List<DrinkModel> result = drinks.toList();

      result = result
          .where((drink) => drink.category == selectedCategory.value)
          .toList();

      if (searchQuery.value.isNotEmpty) {
        result = result
            .where((drink) =>
                drink.name.toLowerCase().contains(searchQuery.value.toLowerCase()))
            .toList();
      }

      filteredDrinks.value = result;
    }
  }

  void updateCarouselIndex(int index) {
    currentCarouselIndex.value = index;
  }
}
