import 'package:get/get.dart';
import 'package:to_do_app/ui/view/create_task_screen.dart';
import 'package:to_do_app/ui/view/home_screen.dart';

class AppRoute {
  static const String home = '/home';
  static const String createTask = '/create-task';
  static final routes = [
    GetPage(name: home, page: () =>  HomeScreen()),
    GetPage(name: createTask, page: () =>  CreateTaskScreen()),
  ];
}