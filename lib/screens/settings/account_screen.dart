import 'package:flutter/material.dart';
import 'package:uict_connect/utils/app_theme.dart';

class AccountScreen extends StatelessWidget {
  const AccountScreen({super.key});

  void _showLogoutDialog(BuildContext context) {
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
        title: Column(
          children: const [
            Text(
              'Account',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w700,
              ),
            ),
            Text(
              '@johndoe',
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w400,
                color: AppColors.textSecondary,
              ),
            ),
          ],
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
        toolbarHeight: 64,
      ),
      body: ListView(
        children: [
          const SizedBox(height: 8),

          _buildAccountItem(
            context: context,
            icon: Icons.alternate_email,
            title: 'Username',
            value: '@johndoe',
            onTap: () {
              // TODO: Edit username
            },
          ),

          _buildAccountItem(
            context: context,
            icon: Icons.badge_outlined,
            title: 'Student ID',
            value: 'UICT/2023/0456',
            onTap: () {
              // TODO: View student ID
            },
          ),

          _buildAccountItem(
            context: context,
            icon: Icons.phone_outlined,
            title: 'Phone',
            value: '+256 700 123 456',
            onTap: () {
              // TODO: Edit phone
            },
          ),

          _buildAccountItem(
            context: context,
            icon: Icons.email_outlined,
            title: 'Email',
            value: 'johndoe@uict.ac.ug',
            onTap: () {
              // TODO: Edit email
            },
          ),

          _buildAccountItem(
            context: context,
            icon: Icons.school_outlined,
            title: 'Department',
            value: 'Computer Science',
            onTap: () {
              // TODO: View department
            },
          ),

          const SizedBox(height: 24),
          const Divider(color: AppColors.divider),
          const SizedBox(height: 8),

          // Log out button
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: TextButton(
              onPressed: () => _showLogoutDialog(context),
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

  Widget _buildAccountItem({
    required BuildContext context,
    required IconData icon,
    required String title,
    required String value,
    required VoidCallback onTap,
  }) {
    return Column(
      children: [
        ListTile(
          leading: Icon(icon, color: AppColors.textSecondary, size: 24),
          title: Text(
            title,
            style: const TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w500,
              color: AppColors.textPrimary,
            ),
          ),
          trailing: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                value,
                style: const TextStyle(
                  fontSize: 14,
                  color: AppColors.textSecondary,
                ),
              ),
              const SizedBox(width: 8),
              const Icon(
                Icons.chevron_right,
                color: AppColors.textSecondary,
                size: 22,
              ),
            ],
          ),
          contentPadding: const EdgeInsets.symmetric(horizontal: 16),
          onTap: onTap,
        ),
        const Divider(
          height: 0.5,
          thickness: 0.5,
          color: AppColors.divider,
          indent: 56,
        ),
      ],
    );
  }
}
