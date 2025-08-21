import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class CustomDatePickerHelper {
  static Future<String?> pickDate({
    required BuildContext context,
    DateTime? initialDate,
    DateTime? firstDate,
    DateTime? lastDate,
    String format = "dd-MM-yyyy",
  }) async {
    DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: initialDate ?? DateTime.now(),
      firstDate: firstDate ?? DateTime(1950),
      lastDate: lastDate ?? DateTime(2100),
    );

    if (pickedDate != null) {
      return DateFormat(format).format(pickedDate);
    }
    return null; // if user cancels
  }
}
