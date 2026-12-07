
import 'package:get/get.dart';

import '../modules/home/home_view.dart';
import '../modules/list_item/list_item_view.dart';
import '../modules/list_item/list_item_binding.dart';
import '../modules/detail_item/detail_item_view.dart';
import '../modules/settings/settings_view.dart';
import '../modules/settings/settings_binding.dart';
import 'app_routes.dart';

class AppPages {
  static final pages = [
    GetPage(
      name: AppRoutes.HOME,
      page: () => const HomeView(),
      transition: Transition.fadeIn,
    ),

    GetPage(
      name: AppRoutes.LIST_ITEM,
      page: () => const ListItemView(),
      binding: ListItemBinding(),
      transition: Transition.rightToLeft,
    ),

    GetPage(
      name: AppRoutes.DETAIL_ITEM,
      page: () => const DetailItemView(),
      transition: Transition.zoom,
    ),

    GetPage(
      name: AppRoutes.SETTINGS,
      page: () => const SettingsView(),
      binding: SettingsBinding(),
      transition: Transition.fadeIn,
    ),
  ];
}
