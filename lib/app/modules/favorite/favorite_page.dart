import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'favorite_page_controller.dart';
import '../../controllers/favorite_controller.dart';
import '../../core/theme/app_theme.dart';
import '../../routes/app_pages.dart';
import '../../data/models/drink_model.dart';

class FavoritePage extends GetView<FavoritePageController> {
  const FavoritePage({super.key});

  @override
  Widget build(BuildContext context) {
    final favoriteController = Get.find<FavoriteController>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Favorite Drinks'),
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            controller.refresh(); // Refresh before going back
            Get.back();
          },
        ),
      ),
      body: Obx(
        () {
          if (controller.favoriteDrinks.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.favorite_border,
                    size: 80,
                    color: AppColors.oldCopper.withOpacity(0.3),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'Belum ada minuman favorit',
                    style: TextStyle(
                      fontSize: 18,
                      color: AppColors.textDark.withOpacity(0.5),
                    ),
                  ),
                ],
              ),
            );
          }

          return Padding(
            padding: const EdgeInsets.all(20),
            child: GridView.builder(
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,
                childAspectRatio: 0.75,
              ),
              itemCount: controller.favoriteDrinks.length,
              itemBuilder: (context, index) {
                final drink = controller.favoriteDrinks[index];
                return _buildDrinkCard(drink, favoriteController);
              },
            ),
          );
        },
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