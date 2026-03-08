import 'dart:io';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:image_picker/image_picker.dart';
import 'package:flutter_gemini/flutter_gemini.dart';
import '../providers/user_provider.dart';
import '../providers/post_provider.dart';
import '../models/post_model.dart';

// CreatePostScreen allows users to compose a new post with text and optional images.
class CreatePostScreen extends StatefulWidget {
  const CreatePostScreen({super.key});

  @override
  State<CreatePostScreen> createState() => _CreatePostScreenState();
}

class _CreatePostScreenState extends State<CreatePostScreen> {
  // Controller to manage the text input for the post content.
  final _contentController = TextEditingController();
  // Variable to store the picked image file.
  File? _image;
  // State to track if AI content generation is in progress.
  bool _isGenerating = false;

  // Opens the gallery to let the user select an image.
  Future<void> _pickImage() async {
    final picker = ImagePicker();
    final pickedFile = await picker.pickImage(source: ImageSource.gallery);
    if (pickedFile != null) {
      setState(() {
        _image = File(pickedFile.path);
      });
    }
  }

  // Uses Gemini AI to enhance or generate a professional post based on user input.
  Future<void> _generateAIContent() async {
    if (_contentController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter a short prompt first.')),
      );
      return;
    }

    setState(() {
      _isGenerating = true;
    });

    try {
      final gemini = Gemini.instance;
      // Requests the AI to generate a LinkedIn-style post.
      final result = await gemini.text(
        "Generate a professional LinkedIn post based on this prompt: ${_contentController.text}",
      );
      
      if (!mounted) return;

      if (result?.output != null) {
        setState(() {
          // Updates the text field with the AI-generated content.
          _contentController.text = result!.output!;
        });
      }
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error generating content: $e')),
      );
    } finally {
      if (mounted) {
        setState(() {
          _isGenerating = false;
        });
      }
    }
  }

  // Submits the post by adding it to the PostProvider.
  void _submitPost() {
    if (_contentController.text.isEmpty && _image == null) return;

    final user = context.read<UserProvider>().user;
    if (user == null) return;

    // Creates a new PostModel instance with the current user and content.
    final newPost = PostModel(
      id: DateTime.now().toString(),
      author: user,
      content: _contentController.text,
      imageUrl: _image?.path, // Note: In production, upload file to a cloud storage first.
      timestamp: DateTime.now(),
    );

    // Adds the post to the shared state.
    context.read<PostProvider>().addPost(newPost);
    // Navigates back to the previous screen (Feed).
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    // Watches the user state to display the current user's profile info.
    final user = context.watch<UserProvider>().user;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Create Post'),
        actions: [
          // Post button triggers the submission logic.
          TextButton(
            onPressed: _submitPost,
            child: const Text('Post', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              // User header showing profile image and name.
              Row(
                children: [
                  CircleAvatar(backgroundImage: NetworkImage(user?.profileImageUrl ?? '')),
                  const SizedBox(width: 10),
                  Text(user?.name ?? '', style: const TextStyle(fontWeight: FontWeight.bold)),
                ],
              ),
              // Multi-line text field for entering post content.
              TextField(
                controller: _contentController,
                maxLines: null,
                decoration: const InputDecoration(
                  hintText: 'What do you want to talk about?',
                  border: InputBorder.none,
                ),
              ),
              // Displays the selected image if one exists.
              if (_image != null)
                Stack(
                  alignment: Alignment.topRight,
                  children: [
                    Image.file(_image!, width: double.infinity, fit: BoxFit.cover),
                    // Option to remove the selected image.
                    IconButton(
                      icon: const Icon(Icons.close, color: Colors.white),
                      onPressed: () => setState(() => _image = null),
                    ),
                  ],
                ),
              const SizedBox(height: 20),
              // Shows a loading indicator while AI is generating content.
              if (_isGenerating) const CircularProgressIndicator(),
            ],
          ),
        ),
      ),
      // Bottom navigation bar for media picking and AI features.
      bottomNavigationBar: BottomAppBar(
        child: Row(
          children: [
            IconButton(icon: const Icon(Icons.image), onPressed: _pickImage),
            IconButton(icon: const Icon(Icons.camera_alt), onPressed: () {}),
            const Spacer(),
            // AI Enhance button to trigger content generation.
            TextButton.icon(
              onPressed: _isGenerating ? null : _generateAIContent,
              icon: const Icon(Icons.auto_awesome),
              label: const Text('AI Enhance'),
            ),
          ],
        ),
      ),
    );
  }
}
