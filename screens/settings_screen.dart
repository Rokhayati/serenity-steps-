import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/app_state.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  final _nameController = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  bool _notificationsEnabled = true;

  @override
  void initState() {
    super.initState();
    final appState = Provider.of<AppState>(context, listen: false);
    _nameController.text = appState.userName ?? '';
    _notificationsEnabled = appState.notificationsEnabled;
  }

  void _saveProfile() {
    if (_formKey.currentState!.validate()) {
      final appState = Provider.of<AppState>(context, listen: false);
      appState.userName = _nameController.text.trim();
      appState.notificationsEnabled = _notificationsEnabled;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Text('Settings saved successfully'),
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
          backgroundColor: const Color(0xFF0F4C4C),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final appState = Provider.of<AppState>(context);
      final isDarkMode = appState.isDarkMode;

  return Scaffold(
    backgroundColor: isDarkMode ? Colors.grey[900] : Colors.white,
      appBar: AppBar(
        title: const Text('Settings'),
        backgroundColor: Colors.white,
        foregroundColor: const Color(0xFF0F4C4C),
        elevation: 0,
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Profile Section
              _buildSectionHeader('Profile'),
              _buildSettingCard(
                child: Column(
                  children: [
                    TextFormField(
                      controller: _nameController,
                      decoration: InputDecoration(
                        labelText: 'Your Name',
                        prefixIcon: Icon(Icons.person, color: Colors.grey[600]),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: BorderSide.none,
                        ),
                        filled: true,
                        fillColor: Colors.grey[100],
                      ),
                      validator: (value) {
                        if (value == null || value.trim().isEmpty) {
                          return 'Please enter your name';
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 16),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: _saveProfile,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF0F4C4C),
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        child: const Text(
                          'Save Profile',
                          style: TextStyle(fontSize: 16),
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 24),

              // Preferences Section
              _buildSectionHeader('Preferences'),
              _buildSettingCard(
                child: Column(
                  children: [
                    _buildSettingSwitch(
                      title: 'Dark Mode',
                      value: appState.isDarkMode,
                      icon: Icons.dark_mode,
                      onChanged: (value) {
                        appState.isDarkMode = value;
                      },
                    ),
                    const Divider(height: 24, thickness: 1),
                    _buildSettingSwitch(
                      title: 'Notifications',
                      value: _notificationsEnabled,
                      icon: Icons.notifications,
                      onChanged: (value) {
                        setState(() {
                          _notificationsEnabled = value;
                        });
                      },
                    ),
                    const Divider(height: 24, thickness: 1),
                    _buildLanguageDropdown(appState),
                  ],
                ),
              ),

              const SizedBox(height: 24),

              // App Info Section
              _buildSectionHeader('About'),
              _buildSettingCard(
                child: Column(
                  children: [
                    _buildInfoTile(
                      icon: Icons.info,
                      title: 'App Version',
                      value: '1.0.0',
                    ),
                    const Divider(height: 24, thickness: 1),
                    _buildInfoTile(
                      icon: Icons.privacy_tip,
                      title: 'Privacy Policy',
                      onTap: () {
                        // Navigate to privacy policy
                      },
                    ),
                    const Divider(height: 24, thickness: 1),
                    _buildInfoTile(
                      icon: Icons.help,
                      title: 'Help & Support',
                      onTap: () {
                        // Navigate to help screen
                      },
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Text(
        title,
        style: const TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.bold,
          color: Color(0xFF0F4C4C),
        ),
      ),
    );
  }

  Widget _buildSettingCard({required Widget child}) {
    return Card(
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(
          color: Colors.grey[300]!,
          width: 1,
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: child,
      ),
    );
  }

  Widget _buildSettingSwitch({
    required String title,
    required bool value,
    required IconData icon,
    required ValueChanged<bool> onChanged,
  }) {
    return Row(
      children: [
        Icon(icon, color: Colors.grey[600]),
        const SizedBox(width: 16),
        Expanded(
          child: Text(
            title,
            style: const TextStyle(fontSize: 16),
          ),
        ),
        Switch(
          value: value,
          onChanged: onChanged,
          activeColor: const Color(0xFF0F4C4C),
        ),
      ],
    );
  }

  Widget _buildLanguageDropdown(AppState appState) {
    return Row(
      children: [
        Icon(Icons.language, color: Colors.grey[600]),
        const SizedBox(width: 16),
        Expanded(
          child: DropdownButtonFormField<String>(
            value: appState.selectedLanguage,
            items: const [
              DropdownMenuItem(value: 'English', child: Text('English')),
              DropdownMenuItem(value: 'Arabic', child: Text('Arabic')),
              DropdownMenuItem(value: 'French', child: Text('French')),
            ],
            onChanged: (lang) {
              if (lang != null) {
                appState.selectedLanguage = lang;
              }
            },
            decoration: InputDecoration(
              labelText: 'Language',
              border: InputBorder.none,
              contentPadding: EdgeInsets.zero,
            ),
            style: const TextStyle(fontSize: 16),
          ),
        ),
      ],
    );
  }

  Widget _buildInfoTile({
    required IconData icon,
    required String title,
    String? value,
    VoidCallback? onTap,
  }) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: Icon(icon, color: Colors.grey[600]),
      title: Text(
        title,
        style: const TextStyle(fontSize: 16),
      ),
      trailing: value != null
          ? Text(
              value,
              style: TextStyle(
                color: Colors.grey[600],
                fontSize: 14,
              ),
            )
          : const Icon(Icons.chevron_right),
      onTap: onTap,
    );
  }

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }
}