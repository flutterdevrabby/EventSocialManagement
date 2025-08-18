import 'package:flutter/material.dart';

Future<void> showCustomAlertBox({
  required BuildContext context,
  required String title,
  required String message,
 required  String buttonText,
 required VoidCallback onPressed,
}) {
  return showDialog<void>(
    context: context,
    barrierDismissible: false, // Prevent dismissing by tapping outside
    builder: (BuildContext context) {
      return AlertDialog(
        title: Text(title),
        content: Text(message),
        actions: <Widget>[
          TextButton(
            child: Text('No'),
            onPressed: () {
              Navigator.of(context).pop(); // Dismiss the dialog
            },
          ),
          TextButton(
            onPressed: onPressed,
            child: Text('OK')
          ),
        ],
      );
    },
  );
}