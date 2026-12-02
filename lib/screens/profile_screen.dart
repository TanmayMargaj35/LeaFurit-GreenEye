import 'package:flutter/material.dart';
import '../services/storage_service.dart';
import '../models/user_profile.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final StorageService _storage = StorageService();
  UserProfile? _profile;
  bool _notificationsEnabled = true;
  bool _offlineModeEnabled = true;
  String _language = 'English';

  @override
  void initState() {
    super.initState();
    _loadProfile();
    _loadSettings();
  }

  void _loadProfile() {
    setState(() {
      _profile = _storage.getUserProfile();
    });
  }

  void _loadSettings() {
    setState(() {
      _notificationsEnabled = _storage.getSetting<bool>('notifications', defaultValue: true) ?? true;
      _offlineModeEnabled = _storage.getSetting<bool>('offline_mode', defaultValue: true) ?? true;
      _language = _storage.getSetting<String>('language', defaultValue: 'English') ?? 'English';
    });
  }

  Future<void> _editProfile() async {
    final nameController = TextEditingController(text: _profile?.name ?? '');
    final emailController = TextEditingController(text: _profile?.email ?? '');
    final locationController = TextEditingController(text: _profile?.farmLocation ?? '');

    final result = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Edit Profile'),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: nameController,
                decoration: const InputDecoration(
                  labelText: 'Name',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 15),
              TextField(
                controller: emailController,
                decoration: const InputDecoration(
                  labelText: 'Email',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 15),
              TextField(
                controller: locationController,
                decoration: const InputDecoration(
                  labelText: 'Farm Location',
                  border: OutlineInputBorder(),
                ),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Save'),
          ),
        ],
      ),
    );

    if (result == true) {
      final newProfile = UserProfile(
        name: nameController.text,
        email: emailController.text,
        farmLocation: locationController.text,
        crops: _profile?.crops ?? [],
        createdAt: _profile?.createdAt ?? DateTime.now(),
      );
      await _storage.saveUserProfile(newProfile);
      _loadProfile();
    }
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Profile',
            style: TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.bold,
              color: Color(0xFF2E7D32),
            ),
          ),
          const SizedBox(height: 30),
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(15),
              boxShadow: [
                BoxShadow(
                  color: Colors.green.withOpacity(0.15),
                  blurRadius: 30,
                  offset: const Offset(0, 5),
                ),
              ],
            ),
            child: Column(
              children: [
                CircleAvatar(
                  radius: 50,
                  backgroundColor: const Color(0xFF4CAF50),
                  child: Text(
                    _profile?.name.substring(0, 1).toUpperCase() ?? 'U',
                    style: const TextStyle(
                      fontSize: 40,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ),
                const SizedBox(height: 15),
                Text(
                  _profile?.name ?? 'User',
                  style: const TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF2E7D32),
                  ),
                ),
                const SizedBox(height: 5),
                Text(
                  _profile?.email ?? 'No email set',
                  style: const TextStyle(
                    fontSize: 14,
                    color: Color(0xFF666666),
                  ),
                ),
                const SizedBox(height: 5),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(Icons.location_on, size: 16, color: Color(0xFF666666)),
                    const SizedBox(width: 5),
                    Text(
                      _profile?.farmLocation ?? 'No location set',
                      style: const TextStyle(
                        fontSize: 14,
                        color: Color(0xFF666666),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                ElevatedButton.icon(
                  onPressed: _editProfile,
                  icon: const Icon(Icons.edit),
                  label: const Text('Edit Profile'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF4CAF50),
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 30),
          const Text(
            'Settings',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Color(0xFF2E7D32),
            ),
          ),
          const SizedBox(height: 15),
          Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(15),
              boxShadow: [
                BoxShadow(
                  color: Colors.green.withOpacity(0.15),
                  blurRadius: 30,
                  offset: const Offset(0, 5),
                ),
              ],
            ),
            child: Column(
              children: [
                SwitchListTile(
                  title: const Text('Notifications'),
                  subtitle: const Text('Receive disease alerts and tips'),
                  value: _notificationsEnabled,
                  activeColor: const Color(0xFF4CAF50),
                  onChanged: (value) async {
                    setState(() => _notificationsEnabled = value);
                    await _storage.saveSetting('notifications', value);
                  },
                ),
                const Divider(height: 1),
                SwitchListTile(
                  title: const Text('Offline Mode'),
                  subtitle: const Text('Enable offline disease detection'),
                  value: _offlineModeEnabled,
                  activeColor: const Color(0xFF4CAF50),
                  onChanged: (value) async {
                    setState(() => _offlineModeEnabled = value);
                    await _storage.saveSetting('offline_mode', value);
                  },
                ),
                const Divider(height: 1),
                ListTile(
                  title: const Text('Language'),
                  subtitle: Text(_language),
                  trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                  onTap: () async {
                    final languages = ['English', 'हिन्दी', 'বাংলা', 'తెలుగు', 'தமிழ்'];
                    final selected = await showDialog<String>(
                      context: context,
                      builder: (context) => SimpleDialog(
                        title: const Text('Select Language'),
                        children: languages.map((lang) {
                          return SimpleDialogOption(
                            onPressed: () => Navigator.pop(context, lang),
                            child: Text(lang),
                          );
                        }).toList(),
                      ),
                    );
                    if (selected != null) {
                      setState(() => _language = selected);
                      await _storage.saveSetting('language', selected);
                    }
                  },
                ),
              ],
            ),
          ),
          const SizedBox(height: 30),
          const Text(
            'About',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Color(0xFF2E7D32),
            ),
          ),
          const SizedBox(height: 15),
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(15),
              boxShadow: [
                BoxShadow(
                  color: Colors.green.withOpacity(0.15),
                  blurRadius: 30,
                  offset: const Offset(0, 5),
                ),
              ],
            ),
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'LeaFruit GreenEye',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF2E7D32),
                  ),
                ),
                SizedBox(height: 10),
                Text(
                  'Version 1.0.0',
                  style: TextStyle(fontSize: 14, color: Color(0xFF666666)),
                ),
                SizedBox(height: 10),
                Text(
                  'Your AI-powered plant health companion for early disease detection and treatment recommendations.',
                  style: TextStyle(fontSize: 14, color: Color(0xFF666666)),
                ),
                SizedBox(height: 15),
                Text(
                  '© 2024 LeaFruit GreenEye. All rights reserved.',
                  style: TextStyle(fontSize: 12, color: Color(0xFF999999)),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
