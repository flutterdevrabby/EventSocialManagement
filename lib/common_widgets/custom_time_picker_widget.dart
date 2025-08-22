import 'package:flutter/material.dart';

class CustomTimePickerHelper {
  static Future<String?> pickTime({
    required BuildContext context,
    TimeOfDay? initialTime,
  }) async {
    TimeOfDay? picked = await showTimePicker(
      context: context,
      initialTime: initialTime ?? TimeOfDay.now(),
      builder: (BuildContext context, Widget? child) {
        return MediaQuery(
          data: MediaQuery.of(context).copyWith(alwaysUse24HourFormat: true),
          child: child!,
        );
      },
    );

    if (picked != null) {
      // Format into HH:mm (24-hour)
      final formattedTime =
          "${picked.hour.toString().padLeft(2, '0')}:${picked.minute.toString().padLeft(2, '0')}";
      return formattedTime;
    }

    return null; // user canceled
  }
}
