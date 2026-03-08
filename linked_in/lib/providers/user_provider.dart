// Import necessary Flutter material library for UI and state components
import 'package:flutter/material.dart';
// Import shared_preferences for persistent local data storage
import 'package:shared_preferences/shared_preferences.dart';
// Import the user model to define the user data structure
import '../models/user_model.dart';

/// UserProvider manages the user's profile and authentication state using ChangeNotifier
class UserProvider with ChangeNotifier {
  // Private variable to store the current user data
  UserModel? _user;
  // Private flag to track if the user is currently logged in
  bool _isLoggedIn = false;

  // Getter to access the current user from outside the class
  UserModel? get user => _user;
  // Getter to check the login status from outside the class
  bool get isLoggedIn => _isLoggedIn;

  /// Constructor initializes the provider and triggers loading user data from storage
  UserProvider() {
    _loadUser();
  }

  /// Asynchronously loads user data from the device's local storage (SharedPreferences)
  Future<void> _loadUser() async {
    // Obtain an instance of SharedPreferences for reading stored keys
    final prefs = await SharedPreferences.getInstance();
    
    // Retrieve stored name or use 'Sajo Pogi' as the default if none exists
    final name = prefs.getString('user_name') ?? 'Sajo Pogi';
    // Retrieve stored headline or use 'Software Engineer' as the default
    final headline = prefs.getString('user_headline') ?? 'Software Engineer';
    // Retrieve stored bio or use a default professional bio
    final bio = prefs.getString('user_bio') ?? 'Passionate about building great apps.';
    
    // Initialize the user model with the retrieved or default data
    _user = UserModel(
      id: '1', // Fixed ID for the local user in this simplified app
      name: name,
      headline: headline,
      bio: bio,
      profileImageUrl: 'https://via.placeholder.com/150', // Placeholder profile image
    );
    
    // Load the persistent login state, defaulting to false
    _isLoggedIn = prefs.getBool('is_logged_in') ?? false;
    
    // Notify all listeners (UI widgets) that the user data has been updated
    notifyListeners();
  }

  /// Mocks a login operation by setting the login flag to true and persisting it
  Future<void> login(String email, String password) async {
    // Set the in-memory login state to true
    _isLoggedIn = true;
    // Persist the login state to local storage
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('is_logged_in', true);
    // Notify the UI to update based on the new login status
    notifyListeners();
  }

  /// Logs out the user by resetting the login flag and updating local storage
  Future<void> logout() async {
    // Set the in-memory login state to false
    _isLoggedIn = false;
    // Persist the logged-out state to local storage
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('is_logged_in', false);
    // Notify the UI to refresh (e.g., redirect to login screen)
    notifyListeners();
  }

  /// Updates the user's profile information in memory and local storage
  Future<void> updateProfile(String name, String headline, String bio) async {
    // Check if the user object exists before attempting an update
    if (_user != null) {
      // Create a new user object with updated fields using the copyWith pattern
      _user = _user!.copyWith(name: name, headline: headline, bio: bio);
      
      // Persist the updated profile details to local storage
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('user_name', name);
      await prefs.setString('user_headline', headline);
      await prefs.setString('user_bio', bio);
      
      // Notify the UI that the user profile has changed
      notifyListeners();
    }
  }
}
