import 'package:flutter/material.dart';

class AccountTypeProvider with ChangeNotifier {
  int _selectedIndex = -1;
  bool _showError = false;

  int get selectedIndex => _selectedIndex;
  bool get showError => _showError;

  void selectIndex(int index) {
    _selectedIndex = index;
    _showError = false;
    notifyListeners();
  }

  void showErrorMessage() {
    _showError = true;
    notifyListeners();
  }

  void reset() {
    _selectedIndex = -1;
    _showError = false;
    notifyListeners();
  }
}
