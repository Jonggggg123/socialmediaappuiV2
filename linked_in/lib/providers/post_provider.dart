import 'package:flutter/material.dart';
import '../models/post_model.dart';
import '../models/user_model.dart';

// PostProvider handles the state management for posts using the Provider package.
class PostProvider with ChangeNotifier {
  // _posts is a private list of PostModel objects that holds the current state of the feed.
  final List<PostModel> _posts = [
    PostModel(
      id: '1',
      author: UserModel(
        id: '2',
        name: 'Jane Smith',
        headline: 'Product Manager at TechCorp',
        bio: '',
        profileImageUrl: 'https://via.placeholder.com/150',
      ),
      content: 'Excited to announce our new product launch! #innovation #tech',
      timestamp: DateTime.now().subtract(const Duration(hours: 2)),
      likes: 120,
      comments: 15,
    ),
    PostModel(
      id: '2',
      author: UserModel(
        id: '3',
        name: 'Bob Wilson',
        headline: 'UX Designer',
        bio: '',
        profileImageUrl: 'https://via.placeholder.com/150',
      ),
      content: 'Design is not just what it looks like and feels like. Design is how it works.',
      timestamp: DateTime.now().subtract(const Duration(hours: 5)),
      likes: 85,
      comments: 8,
    ),
  ];

  // Getter to return a copy of the posts list to ensure encapsulation.
  List<PostModel> get posts => [..._posts];

  // addPost allows users to add a new post to the top of the feed and notifies listeners to update the UI.
  void addPost(PostModel post) {
    _posts.insert(0, post);
    notifyListeners();
  }

  // toggleLike handles the logic for liking/unliking a post based on its unique ID.
  void toggleLike(String postId) {
    final index = _posts.indexWhere((p) => p.id == postId);
    if (index != -1) {
      if (_posts[index].isLiked) {
        _posts[index].likes--;
      } else {
        _posts[index].likes++;
      }
      // Toggles the isLiked state and notifies UI of the change.
      _posts[index].isLiked = !_posts[index].isLiked;
      notifyListeners();
    }
  }
}
