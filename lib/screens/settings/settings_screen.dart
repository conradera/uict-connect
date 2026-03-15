import 'package:flutter/material.dart';
import 'package:uict_connect/utils/app_theme.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  final TextEditingController _searchController = TextEditingController();

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _showLogoutDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: const Text(
          'Log out',
          style: TextStyle(fontWeight: FontWeight.w700),
        ),
        content: const Text('Are you sure you want to log out of UICT Connect?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text(
              'Cancel',
              style: TextStyle(color: AppColors.textSecondary),
            ),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              // TODO: Implement logout logic
            },
            child: const Text(
              'Log out',
              style: TextStyle(
                color: AppColors.error,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('Settings'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: ListView(
        children: [
          // Search bar
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
            child: TextField(
              controller: _searchController,
              decoration: InputDecoration(
                hintText: 'Search settings',
                prefixIcon: const Icon(Icons.search, color: AppColors.textHint),
                filled: true,
                fillColor: AppColors.surface,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
                contentPadding: const EdgeInsets.symmetric(vertical: 12),
              ),
            ),
          ),

          // Your Account section
          _buildSectionHeader('Your Account'),
          _buildSettingsItem(
            icon: Icons.person_outline,
            title: 'Account',
            subtitle: 'Account information, student ID, email',
            onTap: () {
              Navigator.pushNamed(context, '/account');
            },
          ),
          _buildSettingsItem(
            icon: Icons.lock_outline,
            title: 'Change password',
            subtitle: 'Change your password at any time',
            onTap: () {
              // TODO: Navigate to change password
            },
          ),
          _buildSettingsItem(
            icon: Icons.shield_outlined,
            title: 'Privacy & Safety',
            subtitle: 'Manage what information you see and share',
            onTap: () {
              // TODO: Navigate to privacy settings
            },
          ),

          const SizedBox(height: 8),
          const Divider(color: AppColors.divider),

          // Notifications section
          _buildSectionHeader('Notifications'),
          _buildSettingsItem(
            icon: Icons.notifications_outlined,
            title: 'Push notifications',
            subtitle: 'Choose what notifications to receive',
            onTap: () {
              // TODO: Navigate to push notification settings
            },
          ),
          _buildSettingsItem(
            icon: Icons.email_outlined,
            title: 'Email notifications',
            subtitle: 'Manage email notification preferences',
            onTap: () {
              // TODO: Navigate to email notification settings
            },
          ),

          const SizedBox(height: 8),
          const Divider(color: AppColors.divider),

          // Accessibility section
          _buildSectionHeader('Accessibility'),
          _buildSettingsItem(
            icon: Icons.display_settings_outlined,
            title: 'Display',
            subtitle: 'Font size, colors, and display',
            onTap: () {
              // TODO: Navigate to display settings
            },
          ),
          _buildSettingsItem(
            icon: Icons.language,
            title: 'Languages',
            subtitle: 'Choose your preferred language',
            onTap: () {
              // TODO: Navigate to language settings
            },
          ),

          const SizedBox(height: 8),
          const Divider(color: AppColors.divider),

          // About section
          _buildSectionHeader('About'),
          _buildSettingsItem(
            icon: Icons.info_outline,
            title: 'About UICT Connect',
            subtitle: 'Version, terms of service, privacy policy',
            onTap: () {
              // TODO: Navigate to about screen
            },
          ),
          _buildSettingsItem(
            icon: Icons.help_outline,
            title: 'Help Center',
            subtitle: 'Get help and support',
            onTap: () {
              // TODO: Navigate to help center
            },
          ),

          const SizedBox(height: 16),
          const Divider(color: AppColors.divider),
          const SizedBox(height: 8),

          // Log out button
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: TextButton(
              onPressed: _showLogoutDialog,
              style: TextButton.styleFrom(
                foregroundColor: AppColors.error,
                alignment: Alignment.centerLeft,
                padding: const EdgeInsets.symmetric(vertical: 12),
              ),
              child: const Text(
                'Log out',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: AppColors.error,
                ),
              ),
            ),
          ),

          const SizedBox(height: 32),
        ],
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 4),
      child: Text(
        title,
        style: const TextStyle(
          fontSize: 13,
          fontWeight: FontWeight.w600,
          color: AppColors.textSecondary,
          letterSpacing: 0.5,
        ),
      ),
    );
  }

  Widget _buildSettingsItem({
    required IconData icon,
    required String title,
    String? subtitle,
    required VoidCallback onTap,
  }) {
    return ListTile(
      leading: Icon(icon, color: AppColors.textSecondary, size: 24),
      title: Text(
        title,
        style: const TextStyle(
          fontSize: 15,
          fontWeight: FontWeight.w500,
          color: AppColors.textPrimary,
        ),
      ),
      subtitle: subtitle != null
          ? Padding(
              padding: const EdgeInsets.only(top: 2),
              child: Text(
                subtitle,
                style: const TextStyle(
                  fontSize: 13,
                  color: AppColors.textSecondary,
                ),
              ),
            )
          : null,
      trailing: const Icon(
        Icons.chevron_right,
        color: AppColors.textSecondary,
        size: 22,
      ),
      contentPadding: const EdgeInsets.symmetric(horizontal: 16),
      onTap: onTap,
    );
  }
}
