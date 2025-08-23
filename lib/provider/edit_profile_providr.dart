import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import '../helpers/navigation_service.dart';

class EditProfileProvider extends ChangeNotifier {
  File? _selectedImage;
  File? get selectedImage => _selectedImage;

  final ImagePicker picker = ImagePicker();
  Future<void> openCamera() async {
    final XFile? image = await picker.pickImage(source: ImageSource.camera);

    if (image != null) {
      _selectedImage = File(image.path);
      NavigationService.goBack;
      notifyListeners();
    }
  }

  //
  Future<void> opengallery() async {
    final XFile? image = await picker.pickImage(source: ImageSource.gallery);
    if (image != null) {
      _selectedImage = File(image.path);
      NavigationService.goBack;
      notifyListeners();
    }
  }
}
