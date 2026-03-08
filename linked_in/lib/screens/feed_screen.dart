// Import necessary Flutter material package for UI components
import 'package:flutter/material.dart';

/// Post data model that defines the structure of a social media post
class Post {
  // Name of the user who created the post
  final String userName;
  // Professional headline of the user (optional)
  final String? userHeadline;
  // URL to the user's profile picture (optional)
  final String? userProfileUrl;
  // The main text content of the post
  final String content;
  // URL to an image associated with the post (optional)
  final String? imageUrl;

  // Constructor with required and optional parameters for a post
  Post({
    required this.userName,
    this.userHeadline,
    this.userProfileUrl,
    required this.content,
    this.imageUrl,
  });
}

/// FeedScreen is the main screen showing a list of posts in a feed format
class FeedScreen extends StatelessWidget {
  const FeedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Hardcoded mock data to simulate posts from a network or database
    final List<Post> posts = [
      Post(
        userName: "Anib",
        userHeadline: "Advanced Large Language Model",
        content: "I've just been integrated into this LinkedIn clone! Check out this professional view.",
        imageUrl: "https://picsum.photos/id/1/600/400",
      ),
      Post(
        userName: "Flutter Developer",
        userHeadline: "Mobile App Enthusiast",
        content: "Building the future of networking apps with Flutter and Dart.",
        imageUrl: "https://picsum.photos/id/2/600/400",
      ),
    ];

    // Scaffold provides the basic visual layout structure of the screen
    return Scaffold(
      // Set the background color to black for a dark theme aesthetic
      backgroundColor: Colors.black,
      // AppBar is the top navigation and identity bar of the screen
      appBar: AppBar(
        // Set the background to the specific LinkedIn dark gray color
        backgroundColor: const Color(0xFF1D2226),
        elevation: 0, // Flat design with no shadow
        // Apply white theme to all icons inside the AppBar
        iconTheme: const IconThemeData(color: Colors.white),
        
        // --- SEARCH BAR IMPLEMENTATION IN APPBAR TITLE ---
        title: Container(
          height: 35, // Fixed height for a compact search bar appearance
          decoration: BoxDecoration(
            // Darker gray color for the search bar background
            color: const Color(0xFF38434F),
            borderRadius: BorderRadius.circular(4), // Slightly rounded corners
          ),
          // Row holds the search icon and the "Search" placeholder text
          child: const Row(
            children: [
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 8.0),
                child: Icon(Icons.search, color: Colors.white70, size: 20),
              ),
              Text(
                "Search",
                style: TextStyle(color: Colors.white70, fontSize: 14),
              ),
            ],
          ),
        ),
        // Actions are the icons on the right side of the AppBar
        actions: [
          IconButton(
            icon: const Icon(Icons.message_rounded, color: Colors.white),
            onPressed: () {
              // Action logic for messaging would go here
            },
          ),
        ],
      ),
      // ListView.builder efficiently creates a scrollable list of posts
      body: ListView.builder(
        itemCount: posts.length, // Total number of posts to display
        itemBuilder: (context, index) {
          // Returns a custom PostCard widget for each post in the list
          return PostCard(post: posts[index]);
        },
      ),
    );
  }
}

/// PostCard is a reusable widget that displays the details of a single post
class PostCard extends StatelessWidget {
  final Post post;

  const PostCard({super.key, required this.post});

  @override
  Widget build(BuildContext context) {
    // Card provides a material container with elevation and styling
    return Card(
      // Remove default card margins for a full-width look in the feed
      margin: const EdgeInsets.symmetric(vertical: 4, horizontal: 0),
      elevation: 0.5,
      // Rectangular shape with no rounded corners for a modern professional look
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.zero),
      // Set the card color to match the AppBar's dark theme
      color: const Color(0xFF1D2226),
      // Column arranges the post components vertically
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // ListTile organizes the user's avatar, name, and headline
          ListTile(
            leading: CircleAvatar(
              backgroundColor: Colors.blue,
              // Display profile image if available, otherwise show a person icon
              backgroundImage: post.userProfileUrl != null
                  ? NetworkImage(post.userProfileUrl!)
                  : null,
              child: post.userProfileUrl == null
                  ? const Icon(Icons.person, color: Colors.white)
                  : null,
            ),
            title: Text(
              post.userName,
              style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
            ),
            subtitle: Text(
              post.userHeadline ?? 'Professional',
              style: const TextStyle(color: Colors.white70),
            ),
            // "More" options icon on the right
            trailing: IconButton(
              icon: const Icon(Icons.more_horiz, color: Colors.white70),
              onPressed: () {},
            ),
          ),

          // Padding provides spacing around the post's text content
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Text(
              post.content,
              style: const TextStyle(color: Colors.white),
            ),
          ),

          // --- CONDITIONAL IMAGE DISPLAY ---
          // Only show the image section if an image URL is provided
          if (post.imageUrl != null && post.imageUrl!.isNotEmpty)
            Padding(
              padding: const EdgeInsets.only(top: 8.0),
              child: Image.network(
                post.imageUrl!,
                width: double.infinity, // Image fills the width of the card
                fit: BoxFit.cover,       // Ensures the image fills its container nicely
                // Displays a loading indicator while the image is downloading
                loadingBuilder: (context, child, loadingProgress) {
                  if (loadingProgress == null) return child;
                  return Container(
                    height: 200,
                    color: Colors.grey[900],
                    child: const Center(child: CircularProgressIndicator()),
                  );
                },
                // Displays a placeholder icon if the image fails to load
                errorBuilder: (context, error, stackTrace) => Container(
                  height: 100,
                  width: double.infinity,
                  color: Colors.grey[900],
                  child: const Center(child: Icon(Icons.broken_image, color: Colors.grey)),
                ),
              ),
            ),

          // Divider creates a thin horizontal line separating content and buttons
          const Divider(height: 1, color: Colors.white10),
          
          // Interaction Buttons Row (Like, Comment, Repost, Send)
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 4),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildActionButton(Icons.thumb_up_outlined, 'Like'),
                _buildActionButton(Icons.comment_outlined, 'Comment'),
                _buildActionButton(Icons.repeat, 'Repost'),
                _buildActionButton(Icons.send, 'Send'),
              ],
            ),
          ),
        ],
      ),
    );
  }

  /// Helper method to create a standardized interaction button
  Widget _buildActionButton(IconData icon, String label) {
    // TextButton.icon combines an icon and a text label into a single button
    return TextButton.icon(
      onPressed: () {
        // Handle button click (e.g., like post, open comments)
      },
      icon: Icon(icon, color: Colors.white70, size: 18),
      label: Text(
        label,
        style: const TextStyle(color: Colors.white70, fontSize: 12, fontWeight: FontWeight.w600),
      ),
    );
  }
}
