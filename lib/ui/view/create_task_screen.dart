import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:to_do_app/controller/create_task_controller.dart';
import 'package:to_do_app/ui/config/theme_color.dart';
import 'package:to_do_app/ui/widget/my_bottom.dart';
import 'package:to_do_app/ui/widget/reusable_widget/my_input_fied.dart';

class CreateTaskScreen extends StatelessWidget {
  CreateTaskScreen({super.key});
  final controller = Get.put(CreateTaskController());
  final titleConttoller = TextEditingController();
  final noteConttoller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: _addAppBar(),
      body: SingleChildScrollView(
        child: GetBuilder<CreateTaskController>(
          builder: (controller) {
            return Column(
              children: [
                Text("Create Task ", style: subHeadingStyle),
                SizedBox(height: 20),
                MyInputField(
                  controller: titleConttoller,
                  title: "Take a note",
                  hint: "Title",
                  contentPadding: EdgeInsets.only(
                    top: 10,
                    left: 14,
                    bottom: 10,
                  ),
                ),
                MyInputField(
                  controller: noteConttoller,
                  hint: "Note",
                  height: 100,
                  contentPadding: const EdgeInsets.only(
                    top: 10,
                    left: 14,
                    bottom: 50,
                  ),
                ),
                SizedBox(height: 10),
                MyInputField(
                  title: "Date",
                  hint: DateFormat.yMd().format(controller.selectedDate),
                  contentPadding: const EdgeInsets.only(
                    top: 10,
                    left: 14,
                    bottom: 10,
                  ),
                  widget: IconButton(
                    onPressed: () {
                      controller.getDateFromPicker();
                    },
                    icon: Icon(Icons.calendar_today_outlined),
                  ),
                ),
                SizedBox(height: 10),
                Row(
                  children: [
                    Expanded(
                      child: MyInputField(
                        title: "Start Time",
                        hint: controller.startTime,
                        contentPadding: const EdgeInsets.only(
                          top: 10,
                          left: 14,
                          bottom: 10,
                        ),
                        widget: IconButton(
                          onPressed: () {
                            controller.getTimeFromPicker(isStartTime: true);
                          },
                          icon: Icon(Icons.access_time_rounded),
                        ),
                      ),
                    ),
                    Expanded(
                      child: MyInputField(
                        title: "End Time",
                        hint: controller.endTime,
                        contentPadding: const EdgeInsets.only(
                          top: 10,
                          left: 14,
                          bottom: 10,
                        ),
                        widget: IconButton(
                          onPressed: () {
                            controller.getTimeFromPicker(isStartTime: false);
                          },
                          icon: Icon(Icons.access_time_rounded),
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 10),
                MyInputField(
                  title: "Remind",
                  hint: "${controller.selectedRemind} minutes early",
                  contentPadding: const EdgeInsets.only(
                    top: 10,
                    left: 14,
                    bottom: 10,
                  ),
                  widget: DropdownButton(
                    icon: const Icon(Icons.keyboard_arrow_down),
                    iconSize: 32,
                    elevation: 4,
                    style: subHeadingStyle,
                    underline: Container(height: 0),
                    onChanged: (String? newValue) {
                      controller.selectedRemind = int.parse(newValue!);
                      controller.update();
                    },
                    items: controller.remindList.map<DropdownMenuItem<String>>((
                      int value,
                    ) {
                      return DropdownMenuItem<String>(
                        value: value.toString(),
                        child: Text("$value"),
                      );
                    }).toList(),
                  ),
                ),
                SizedBox(height: 10),
                MyInputField(
                  title: "Repeat",
                  hint: controller.selectedRepeat,
                  contentPadding: const EdgeInsets.only(
                    top: 10,
                    left: 14,
                    bottom: 10,
                  ),
                  widget: DropdownButton(
                    icon: const Icon(Icons.keyboard_arrow_down),
                    iconSize: 32,
                    elevation: 4,
                    style: subHeadingStyle,
                    underline: Container(height: 0),
                    onChanged: (String? newValue) {
                      controller.selectedRepeat = newValue!;
                      controller.update();
                    },
                    items: controller.repeatList.map<DropdownMenuItem<String>>((
                      String value,
                    ) {
                      return DropdownMenuItem<String>(
                        value: value,
                        child: Text(value),
                      );
                    }).toList(),
                  ),
                ),
                SizedBox(height: 10),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    _colorPallete(),
                    Container(
                      margin: const EdgeInsets.only(right: 20, left: 14),
                      child: MyBottom(
                        text: "Create Task",
                        onTap: () {
                          _validateData();
                        },
                      ),
                    ),
                  ],
                ),
              ],
            );
          },
        ),
      ),
    );
  }

  _validateData() {
    if (titleConttoller.text.isNotEmpty && noteConttoller.text.isNotEmpty) {
      // Add to database
      Get.back();
    } else if (titleConttoller.text.isEmpty || noteConttoller.text.isEmpty) {
      Get.snackbar(
        "Required",
        "All fields are required",
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.white,
        colorText: Colors.red,
        icon: const Icon(Icons.warning_amber_outlined, color: Colors.red),
      );
    }
  }

  _colorPallete() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: Text("Color", style: subHeadingStyle),
        ),
        SizedBox(height: 10),
        Wrap(
          children: List<Widget>.generate(3, (int index) {
            return GestureDetector(
              onTap: () {
                controller.selectedColor = index;
                controller.update();
              },
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: CircleAvatar(
                  radius: 14,
                  backgroundColor: index == 0
                      ? AppColors.primary
                      : index == 1
                      ? Colors.pink
                      : Colors.yellow,
                  child: controller.selectedColor == index
                      ? const Icon(Icons.done, color: Colors.white, size: 16)
                      : Container(),
                ),
              ),
            );
          }),
        ),
      ],
    );
  }

  _addAppBar() {
    return AppBar(
      leading: GestureDetector(
        onTap: () {
          Get.back();
        },
        child: Icon(Icons.arrow_back_ios, size: 24),
      ),
      actions: const [Icon(Icons.person_outline, size: 24)],
    );
  }
}
