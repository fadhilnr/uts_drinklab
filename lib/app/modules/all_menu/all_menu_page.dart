import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'all_menu_controller.dart';
import '../../controllers/favorite_controller.dart';
import '../../core/theme/app_theme.dart';
import '../../routes/app_pages.dart';
import '../../data/models/drink_model.dart';

class AllMenuPage extends GetView<AllMenuController> {
  const AllMenuPage({super.key});

  @override
  Widget build(BuildContext context) {
    final favoriteController = Get.find<FavoriteController>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('All Menu'),
        centerTitle: true,
      ),
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                children: [
                  // Search Bar
                  Container(
                    decoration: BoxDecoration(
                      color: AppColors.seashell,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: TextField(
                      onChanged: controller.updateSearchQuery,
                      decoration: InputDecoration(
                        hintText: 'Cari minuman...',
                        prefixIcon: Icon(Icons.search, color: AppColors.oldCopper),
                        border: InputBorder.none,
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 14,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),

                  // Category Filter
                  SizedBox(
                    height: 40,
                    child: Obx(
                      () => ListView.builder(
                        scrollDirection: Axis.horizontal,
                        itemCount: controller.categories.length,
                        itemBuilder: (context, index) {
                          final category = controller.categories[index];
                          final isSelected = controller.selectedCategory.value == category;
                          return Padding(
                            padding: const EdgeInsets.only(right: 8),
                            child: ChoiceChip(
                              label: Text(category),
                              selected: isSelected,
                              onSelected: (selected) {
                                if (selected) {
                                  controller.selectCategory(category);
                                }
                              },
                              backgroundColor: AppColors.seashell,
                              selectedColor: AppColors.oldCopper,
                              labelStyle: TextStyle(
                                color: isSelected ? Colors.white : AppColors.textDark,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // Grid Menu
            Expanded(
              child: Obx(
                () {
                  if (controller.filteredDrinks.isEmpty) {
                    return Center(
                      child: Text(
                        'Tidak ada minuman ditemukan',
                        style: TextStyle(
                          fontSize: 16,
                          color: AppColors.textDark.withOpacity(0.5),
                        ),
                      ),
                    );
                  }

                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: GridView.builder(
                      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        crossAxisSpacing: 16,
                        mainAxisSpacing: 16,
                        childAspectRatio: 0.75,
                      ),
                      itemCount: controller.filteredDrinks.length,
                      itemBuilder: (context, index) {
                        final drink = controller.filteredDrinks[index];
                        return _buildDrinkCard(drink, favoriteController);
                      },
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDrinkCard(DrinkModel drink, FavoriteController favoriteController) {
    return GestureDetector(
      onTap: () => Get.toNamed(Routes.DETAIL, arguments: drink),
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.seashell,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 8,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              children: [
                ClipRRect(
                  borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
                  child: Image.asset(
                    drink.image,
                    height: 120,
                    width: double.infinity,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) {
                      return Container(
                        height: 120,
                        color: AppColors.butterYellow,
                        child: Icon(
                          Icons.local_drink,
                          size: 50,
                          color: AppColors.oldCopper,
                        ),
                      );
                    },
                  ),
                ),
                Positioned(
                  top: 8,
                  right: 8,
                  child: InkWell(
                    onTap: () => favoriteController.toggleFavorite(drink.id),
                    child: Container(
                      padding: const EdgeInsets.all(6),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        shape: BoxShape.circle,
                      ),
                      child: Obx(
                        () => Icon(
                          favoriteController.isFavorite(drink.id)
                              ? Icons.favorite
                              : Icons.favorite_border,
                          color: AppColors.pink,
                          size: 20,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(10),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Flexible(
                      child: Text(
                        drink.name,
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.bold,
                          color: AppColors.textDark,
                          height: 1.2,
                        ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        Icon(
                          Icons.star,
                          size: 14,
                          color: AppColors.butterYellow,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          drink.rating.toString(),
                          style: TextStyle(
                            fontSize: 12,
                            color: AppColors.textDark,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}