import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/user_provider.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final _nameController = TextEditingController();
  final _headlineController = TextEditingController();
  final _bioController = TextEditingController();
  bool _isEditing = false;

  @override
  void initState() {
    super.initState();
    final user = context.read<UserProvider>().user;
    if (user != null) {
      _nameController.text = user.name;
      _headlineController.text = user.headline;
      _bioController.text = user.bio;
    }
  }

  void _saveProfile() {
    context.read<UserProvider>().updateProfile(
      _nameController.text,
      _headlineController.text,
      _bioController.text,
    );
    setState(() => _isEditing = false);
  }

  @override
  Widget build(BuildContext context) {
    final user = context.watch<UserProvider>().user;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Profile'),
        actions: [
          if (!_isEditing)
            IconButton(icon: const Icon(Icons.edit), onPressed: () => setState(() => _isEditing = true))
          else
            IconButton(icon: const Icon(Icons.save), onPressed: _saveProfile),
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () => context.read<UserProvider>().logout(),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Stack(
              alignment: Alignment.center,
              clipBehavior: Clip.none,
              children: [
                Container(
                  height: 150,
                  width: double.infinity,
                  color: Colors.blueGrey[200],
                ),
                Positioned(
                  top: 100,
                  child: CircleAvatar(
                    radius: 50,
                    backgroundColor: Colors.white,
                    child: CircleAvatar(
                      radius: 46,
                      backgroundImage: NetworkImage(user?.profileImageUrl ?? ''),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 60),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (_isEditing) ...[
                    TextField(
                      controller: _nameController,
                      decoration: const InputDecoration(labelText: 'Name'),
                    ),
                    TextField(
                      controller: _headlineController,
                      decoration: const InputDecoration(labelText: 'Headline'),
                    ),
                    const SizedBox(height: 16),
                    TextField(
                      controller: _bioController,
                      maxLines: 3,
                      decoration: const InputDecoration(labelText: 'Bio', border: OutlineInputBorder()),
                    ),
                  ] else ...[
                    Text(user?.name ?? '', style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
                    Text(user?.headline ?? '', style: const TextStyle(fontSize: 16)),
                    const SizedBox(height: 16),
                    const Text('About', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 8),
                    Text(user?.bio ?? ''),
                  ],
                  const SizedBox(height: 24),
                  const Divider(),
                  const Text('Activity', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  const ListTile(
                    leading: Icon(Icons.people),
                    title: Text('500+ connections'),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
