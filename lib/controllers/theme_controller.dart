import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:flutter/services.dart';

class ThemeController extends GetxController {
  final box = GetStorage();

  RxBool isDarkMode = false.obs;

  @override
  void onInit() {
    super.onInit();

    loadTheme();
  }

  void loadTheme() {
    isDarkMode.value = box.read("darkMode") ?? false;

    Get.changeThemeMode(isDarkMode.value ? ThemeMode.dark : ThemeMode.light);
    SystemChrome.setSystemUIOverlayStyle(
      SystemUiOverlayStyle(
        statusBarColor: isDarkMode.value
            ? const Color(0xFF0F0F0F)
            : const Color(0xFFF5F5F7),

        systemNavigationBarColor: isDarkMode.value
            ? const Color(0xFF0F0F0F)
            : const Color(0xFFF5F5F7),

        statusBarIconBrightness: isDarkMode.value
            ? Brightness.light
            : Brightness.dark,

        statusBarBrightness: isDarkMode.value
            ? Brightness.light
            : Brightness.dark,

        systemNavigationBarIconBrightness: isDarkMode.value
            ? Brightness.light
            : Brightness.dark,
      ),
    );
  }

  void toggleTheme(bool value) {
    isDarkMode.value = value;

    box.write("darkMode", value);

    Get.changeThemeMode(value ? ThemeMode.dark : ThemeMode.light);

    SystemChrome.setSystemUIOverlayStyle(
      SystemUiOverlayStyle(
        statusBarColor: value
            ? const Color(0xFF0F0F0F)
            : const Color(0xFFF5F5F7),

        systemNavigationBarColor: value
            ? const Color(0xFF0F0F0F)
            : const Color(0xFFF5F5F7),

        statusBarIconBrightness: value ? Brightness.light : Brightness.dark,

        statusBarBrightness: value ? Brightness.light : Brightness.dark,

        systemNavigationBarIconBrightness: value
            ? Brightness.light
            : Brightness.dark,
      ),
    );
  }
}
