import 'package:get/get.dart';
import '../modules/home/home_page.dart';
import '../modules/home/home_binding.dart';
import '../modules/detail/detail_page.dart';
import '../modules/detail/detail_binding.dart';
import '../modules/favorite/favorite_page.dart';
import '../modules/favorite/favorite_binding.dart';
import '../modules/all_menu/all_menu_page.dart';
import '../modules/all_menu/all_menu_binding.dart';

part 'app_routes.dart';

class AppPages {
  AppPages._();

  static const INITIAL = Routes.HOME;

  static final routes = [
    GetPage(
      name: Routes.HOME,
      page: () => const HomePage(),
      binding: HomeBinding(),
    ),
    GetPage(
      name: Routes.DETAIL,
      page: () => const DetailPage(),
      binding: DetailBinding(),
    ),
    GetPage(
      name: Routes.FAVORITE,
      page: () => const FavoritePage(),
      binding: FavoriteBinding(),
    ),
    GetPage(
      name: Routes.ALL_MENU,
      page: () => const AllMenuPage(),
      binding: AllMenuBinding(),
    ),
  ];
}