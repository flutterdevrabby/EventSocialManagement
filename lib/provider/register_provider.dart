import 'package:flutter/material.dart';

class RegisterProvider extends ChangeNotifier {
  int price = 150;

  void increasePrice() {
    price = price * 2;
    notifyListeners();
  }

  void decreasePrice() {
    // Prevent price from going below 1
    if (price > 1) {
      price = (price / 2).round();
      notifyListeners();
    }
  }
}