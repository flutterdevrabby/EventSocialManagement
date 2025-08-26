import 'dart:developer';

import 'package:collegepark50_app/networks/api_acess.dart';
import 'package:flutter/material.dart';

class HomeFeedProvider extends ChangeNotifier {
  Set<int> likeList = {};

  void toggleLikeUpdate(int id) {
    if (likeList.contains(id)) {
      likeList.remove(id);
      feedLikeUnlikeRxObj.feedLikeUnlikeRx(id: id);
      log("Unliked: $id, Current Likes: $likeList");
    } else {
      likeList.add(id);

      feedLikeUnlikeRxObj.feedLikeUnlikeRx(id: id);
      log("Unliked: $id, Current Likes: $likeList");
    }
    notifyListeners();
  }
}




/* 
import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:get_storage/get_storage.dart';

class HomeFeedProvider extends ChangeNotifier {
  Set<int> likeList = {};
  final box = GetStorage();

   final String _storageKey = 'user_likes';

  HomeFeedProvider() {
    // Load liked items from storage when the provider is initialized
    _loadLikes();
  }

  void _loadLikes() {
    // Retrieve stored likes from GetStorage, if any
    final storedLikes = box.read(_storageKey);
    if (storedLikes != null && storedLikes is List) {
      likeList = Set<int>.from(storedLikes.map((e) => e as int));
    }
    notifyListeners();
  }

  void toggleLikeUpdate(int index) {
    if (likeList.contains(index)) {
      likeList.remove(index);
      log("Unliked: $index, Current Likes: $likeList");
    } else {
      likeList.add(index);
      log("Liked: $index, Current Likes: $likeList");
    }
    // Save updated likes to GetStorage
    box.write(_storageKey, likeList.toList());
    notifyListeners();
  }
} */