import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:to_do_app/controller/home_controller.dart';
import 'package:to_do_app/ui/config/app_route.dart';
import 'package:to_do_app/ui/config/theme_color.dart';

void main() async {
  await GetStorage.init();
  Get.put(HomeController());
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return GetBuilder<HomeController>(
      builder: (controller) => GetMaterialApp(
        title: 'Flutter Demo',
        debugShowCheckedModeBanner: false,
        theme: ThemeColor.lightTheme,
        darkTheme: ThemeColor.darkTheme,
        themeMode: controller.themeMode,
        initialRoute: '/home',
        getPages: AppRoute.routes,
      ),
    );
  }
}
