import 'package:flutter/material.dart';
import '../models/post_model.dart';
import '../services/post_service.dart';

class PostProvider extends ChangeNotifier {
  List<PostModel> posts = [];

  bool isLoading = false;
  String errorMessage = '';

  Future<void> fetchPosts() async {
    try {
      isLoading = true;
      errorMessage = '';
      notifyListeners();

      posts = await PostService.getPosts();
    } catch (e) {
      errorMessage = 'Failed to fetch posts: $e';
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }
}
