// Import the user model to link each post to an author
import 'user_model.dart';

/// PostModel defines the data structure for a social media post in the application
class PostModel {
  // Unique identifier for the post
  final String id;
  // The user who created the post (embedded user object)
  final UserModel author;
  // The main text content written by the author
  final String content;
  // An optional URL for an image attached to the post
  final String? imageUrl;
  // The exact date and time when the post was created
  final DateTime timestamp;
  
  // Mutable fields that change based on user interaction:
  // Number of likes received by the post
  int likes;
  // Number of comments posted on this specific thread
  int comments;
  // Tracks if the current user has liked this post
  bool isLiked;

  // Constructor with required parameters for creating a new PostModel instance
  PostModel({
    required this.id,
    required this.author,
    required this.content,
    this.imageUrl,
    required this.timestamp,
    // Initialize interaction counters with default values
    this.likes = 0,
    this.comments = 0,
    this.isLiked = false,
  });
}
