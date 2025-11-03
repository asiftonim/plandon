import 'package:get/get.dart';
import 'package:flutter/material.dart';

class DateTimeController extends GetxController {
  // Observables
  var selectedTime = TimeOfDay.now().obs;
  var selectedDate = DateTime.now().obs;

  // Pick Time
  Future<void> pickTime(BuildContext context) async {
    final TimeOfDay? pickedTime = await showTimePicker(
      context: context,
      initialTime: selectedTime.value,
    );
    if (pickedTime != null) {
      selectedTime.value = pickedTime;
    }
  }

  // Pick Date
  Future<void> pickDate(BuildContext context) async {
    final DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: selectedDate.value,
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );
    if (pickedDate != null) {
      selectedDate.value = pickedDate;
    }
  }

  // Format Time (hh:mm am/pm)
  String get formattedTime {
    final hour = selectedTime.value.hourOfPeriod.toString().padLeft(2, '0');
    final minute = selectedTime.value.minute.toString().padLeft(2, '0');
    final period = selectedTime.value.period == DayPeriod.am ? "AM" : "PM";
    return "$hour:$minute $period";
  }

  // Format Date (Sep 7 2025)
  String get formattedDate {
    return "${selectedDate.value.day} "
        "${_monthName(selectedDate.value.month)} "
        "${selectedDate.value.year}";
  }

  String _monthName(int month) {
    const months = [
      "Jan", "Feb", "Mar", "Apr", "May", "Jun",
      "Jul", "Aug", "Sep", "Oct", "Nov", "Dec"
    ];
    return months[month - 1];
  }
}
