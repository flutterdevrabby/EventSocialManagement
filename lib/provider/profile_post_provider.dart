import 'package:flutter/material.dart';

class ProfilePostProvider extends ChangeNotifier {
  Set<int> likeList = {};

  void toggleLikeUpdate(int likeIndex) {
    if (likeList.contains(likeIndex)) {
      likeList.remove(likeIndex);
    } else {
      likeList.add(likeIndex);
    }
    notifyListeners();
  }
}
