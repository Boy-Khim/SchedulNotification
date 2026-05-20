import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:to_do_app/service/notification_helper.dart';

class HomeController extends GetxController {
  final NotifyHelper notifyHelper = NotifyHelper();// Notification helper instance
  final _box = GetStorage();
  final _key = "isDarkMode";// Key for storing theme preference in GetStorage

//init state
  @override
  void onInit() {
    super.onInit();
    notifyHelper.initializeNotification();
    notifyHelper.requestIOSPermissions();
  }
  // Change theme
  bool get _loadThemeFromBox => _box.read(_key) ?? false;
  bool get isDarkMode => _loadThemeFromBox;
  void _saveThemeToBox(bool isDarkMode) => _box.write(_key, isDarkMode);
  ThemeMode get themeMode => isDarkMode ? ThemeMode.dark : ThemeMode.light;
  void toggleTheme() {
    final nextDarkMode = !_loadThemeFromBox;
    Get.changeThemeMode(nextDarkMode ? ThemeMode.dark : ThemeMode.light);
    _saveThemeToBox(nextDarkMode);
    update();
  }
  //Change date
  void dateChange(DateTime date){
    DateTime _selectedDate = DateTime.now();
    update();
  }
}
