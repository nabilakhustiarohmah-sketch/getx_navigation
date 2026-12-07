import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

class SettingsController extends GetxController {
  static const _key = 'isDarkMode';
  final _box = GetStorage();

  late final RxBool isDark;

  @override
  void onInit() {
    super.onInit();
    isDark = (_box.read<bool>(_key) ?? false).obs;
  }

  void toggleDark(bool value) {
    isDark.value = value;
    _box.write(_key, value); // tersimpan permanen di perangkat
    Get.changeThemeMode(value ? ThemeMode.dark : ThemeMode.light);
  }
}
