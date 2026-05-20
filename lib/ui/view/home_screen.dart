import 'package:date_picker_timeline/date_picker_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:to_do_app/controller/home_controller.dart';
import 'package:to_do_app/ui/config/theme_color.dart';
import 'package:to_do_app/ui/widget/my_bottom.dart';


class HomeScreen extends StatelessWidget {
   HomeScreen({super.key});

  final controller = Get.find<HomeController>();

  bool get isDark => controller.isDarkMode;

  @override
  Widget build(BuildContext context) {
    return GetBuilder<HomeController>(
      builder: (_) {
        return Scaffold(
          appBar: _addAppBar(),
          body: Column(
            children: [
              _addTabBar(),
             _addDatePicker(),
            ],
          ),
        );
      },
    );
  }

  _addAppBar(){
    return AppBar(
            leading: GestureDetector(
              onTap: () {
                controller.toggleTheme();
                controller.notifyHelper.displayNotification(
                  title: "Change Theme",
                  body: isDark ? "Activated Dark Mode" : "Activated Light Mode",
                );
                // controller.notifyHelper.scheduledNotification( );
              },
              child: Icon(
                isDark ? Icons.dark_mode : Icons.light_mode_outlined,
                size: 24,
              ),
            ),
            actions: const [Icon(Icons.person_outline, size: 24)],
          );
  }

  _addDatePicker(){
    return  Container(
                margin: EdgeInsets.only(top: 20,left: 20),
                child: DatePicker(
                  height: 100,
                  width: 80,
                  DateTime.now(),
                  initialSelectedDate: DateTime.now(),
                  selectionColor: AppColors.primary,
                  selectedTextColor: Colors.white,
                  dateTextStyle: GoogleFonts.lato(
                    textStyle: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w600,
                      color: Get.isDarkMode ? Colors.grey[400] : Colors.grey[800],
                    ),
                  ),
                   dayTextStyle: GoogleFonts.lato(
                    textStyle: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: Get.isDarkMode ? Colors.grey[400] : Colors.grey[800],
                    ),
                  ),
                  monthTextStyle: GoogleFonts.lato(
                    textStyle: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: Get.isDarkMode ? Colors.grey[400] : Colors.grey[800],
                    ),
                  ),
                  onDateChange: (date) {
                    controller.dateChange(date);
                  },
                ),
              );
  }

  _addTabBar(){
    return Container(
                margin: const EdgeInsets.only(right: 20,left: 20,top: 20),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Container(
                        margin: const EdgeInsets.symmetric(
                          horizontal: 10,
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              DateFormat.yMMMMEEEEd().format(DateTime.now()),
                              style: headingStyle,
                            ),
                            Text('Today',style: subHeadingStyle,),
                          ],
                        ),
                      ),
                    ),
                    MyBottom(text: '+ Add Task', onTap: () {
                        Get.toNamed('/create-task');
                    },),
                  ],
                ),
              );  
  }
}
