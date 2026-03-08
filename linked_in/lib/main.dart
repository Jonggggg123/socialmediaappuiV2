// Import necessary Flutter material design and provider packages
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
// Import Gemini AI package for AI features
import 'package:flutter_gemini/flutter_gemini.dart';
// Import local providers for state management
import 'providers/user_provider.dart';
import 'providers/post_provider.dart';
// Import the main container screen of the application
import 'main_screen.dart';

/// The entry point of the Flutter application
void main() {
  // Ensure that Flutter's engine is fully initialized before starting
  // This is required when performing asynchronous setup before runApp()
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize the Gemini AI engine with a placeholder API key
  // This enables AI-powered features throughout the app
  Gemini.init(apiKey: 'YOUR_GEMINI_API_KEY_HERE');

  // Launch the application wrapped in MultiProvider for global state management
  runApp(
    MultiProvider(
      providers: [
        // Register the UserProvider to manage user-related state (profile, login, etc.)
        ChangeNotifierProvider(create: (_) => UserProvider()),
        // Register the PostProvider to manage social media posts state
        ChangeNotifierProvider(create: (_) => PostProvider()),
      ],
      // The root widget of the application
      child: const LinkedInApp(),
    ),
  );
}

/// The root widget of the application that configures global themes and navigation
class LinkedInApp extends StatelessWidget {
  const LinkedInApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      // The title of the application shown in the device's task switcher
      title: 'LinkedIn On',
      // Disable the 'Debug' banner in the top-right corner during development
      debugShowCheckedModeBanner: false,
      // Define the global visual theme of the application (Dark Mode)
      theme: ThemeData(
        // Set the primary brightness to dark for a professional look
        brightness: Brightness.dark,
        // Set the primary color swatch for standard UI components
        primarySwatch: Colors.blue,
        // Set the default background color for all screens
        scaffoldBackgroundColor: Colors.black,
        // Configure the appearance of the top navigation bar (AppBar)
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF1D2226), // LinkedIn dark gray color
          foregroundColor: Colors.white,      // Color for icons and text in AppBar
          elevation: 0,                       // Remove shadow for a flat design
        ),
        // Configure the look of the bottom navigation bar
        bottomNavigationBarTheme: const BottomNavigationBarThemeData(
          backgroundColor: Color(0xFF1D2226),
          selectedItemColor: Colors.white,
          unselectedItemColor: Colors.grey,
        ),
        // Define the default style for Card widgets used in posts
        cardTheme: const CardThemeData(
          color: Color(0xFF1D2226),
          margin: EdgeInsets.symmetric(vertical: 4),
        ),
        // Define the style for horizontal dividers between UI elements
        dividerTheme: const DividerThemeData(
          color: Colors.grey,
          thickness: 0.5,
        ),
      ),
      // Set the initial screen that users see when the app starts
      home: const MainScreen(),
    );
  }
}
