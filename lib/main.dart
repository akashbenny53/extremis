import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'views/splash/splash.dart';
import 'controllers/todo_controller.dart';
import 'controllers/profile.controller.dart';
import 'controllers/theme_controller.dart';
import 'controllers/settings_controller.dart';
import 'services/notification_service.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await GetStorage.init();

  await NotificationService.init();

  Get.put(TodoController(), permanent: true);

  Get.put(ProfileController(), permanent: true);

  Get.put(ThemeController(), permanent: true);

  Get.put(SettingsController(), permanent: true);

  runApp(const MyApp());
}

class MyApp extends GetView<ThemeController> {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => GetMaterialApp(
        debugShowCheckedModeBanner: false,

        title: "Todo App",

        themeMode: controller.isDarkMode.value
            ? ThemeMode.dark
            : ThemeMode.light,

        theme: ThemeData(
          brightness: Brightness.light,

          scaffoldBackgroundColor: const Color(0xFFF5F5F7),

          cardColor: Colors.white,

          primaryColor: Colors.green,

          splashColor: Colors.transparent,

          highlightColor: Colors.transparent,

          textSelectionTheme: const TextSelectionThemeData(
            cursorColor: Colors.green,
            selectionColor: Color.fromARGB(120, 76, 175, 80),
            selectionHandleColor: Colors.green,
          ),

          appBarTheme: const AppBarTheme(
            backgroundColor: Colors.transparent,

            elevation: 0,

            scrolledUnderElevation: 0,

            centerTitle: true,

            iconTheme: IconThemeData(color: Colors.black),
          ),

          textTheme: const TextTheme(bodyLarge: TextStyle(color: Colors.black)),
        ),
        darkTheme: ThemeData(
          brightness: Brightness.dark,

          scaffoldBackgroundColor: const Color(0xFF0F0F0F),

          cardColor: const Color(0xFF1A1A1A),

          primaryColor: Colors.green,

          splashColor: Colors.transparent,

          highlightColor: Colors.transparent,

          textSelectionTheme: const TextSelectionThemeData(
            cursorColor: Colors.green,
            selectionColor: Color.fromARGB(120, 76, 175, 80),
            selectionHandleColor: Colors.green,
          ),
          appBarTheme: const AppBarTheme(
            backgroundColor: Colors.transparent,

            elevation: 0,

            scrolledUnderElevation: 0,

            centerTitle: true,

            iconTheme: IconThemeData(color: Colors.white),
          ),

          textTheme: const TextTheme(bodyLarge: TextStyle(color: Colors.white)),
        ),

        home: const SplashPage(),
      ),
    );
  }
}
