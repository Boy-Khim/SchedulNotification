import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

class CreateTaskController extends GetxController {
  var selectedDate = DateTime.now();
  var endTime = "10:30";
  var startTime = DateFormat("hh:mm a").format(DateTime.now()).toString();
  var selectedRemind = 5;
  List<int> remindList = [5, 10, 15, 20];
  var selectedRepeat = "None";
  List<String> repeatList = ["None", "Daily", "Weekly", "Monthly"];
  var selectedColor = 0;
  DateTime _datePicker = DateTime.now();
  DateTime get datePicker => _datePicker;


  void getDateFromPicker() async {
    var pickedDate = await showDatePicker(
      context: Get.context!,
      initialDate: DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );
    if (pickedDate != null) {
      selectedDate = pickedDate;
    } else {
      print("Date is not selected");
    }
    update();
  }
  
  void getTimeFromPicker({required bool isStartTime}) async {
    var pickedTime = await showTimePicker(
      context: Get.context!,
      initialTime: TimeOfDay(
        hour: int.parse(startTime.split(":")[0]),
        minute: int.parse(startTime.split(":")[1].split(" ")[0]),
      ),
    );
    String _formatedTime = pickedTime!.format(Get.context!);
    if (isStartTime) {
      startTime = _formatedTime;
    } else if (!isStartTime) {
      endTime = _formatedTime;
    } else {
      print("Time is not selected");
    }
    update();
  }
}