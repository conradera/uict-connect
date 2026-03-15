import 'package:flutter/material.dart';
import 'package:uict_connect/utils/app_theme.dart';
import 'package:uict_connect/screens/profile/profile_screen.dart';
import 'package:uict_connect/screens/communities/communities_screen.dart';
import 'package:uict_connect/screens/home/bookmarks_screen.dart';
import 'package:uict_connect/screens/marketplace/marketplace_screen.dart';
import 'package:uict_connect/screens/events/events_screen.dart';
import 'package:uict_connect/screens/documents/documents_screen.dart';
import 'package:uict_connect/screens/suggestions/suggestion_box_screen.dart';
import 'package:uict_connect/screens/home/campus_map_screen.dart';
import 'package:uict_connect/screens/settings/settings_screen.dart';

class AppDrawer extends StatefulWidget {
  const AppDrawer({super.key});

  @override
  State<AppDrawer> createState() => _AppDrawerState();
}

class _AppDrawerState extends State<AppDrawer> {
  bool _isDarkMode = false;

  void _navigateTo(Widget screen) {
    Navigator.pop(context);
    Navigator.push(context, MaterialPageRoute(builder: (_) => screen));
  }

  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: AppColors.background,
      child: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 20, 20, 0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const CircleAvatar(
                    radius: 28,
                    backgroundImage:
                        NetworkImage('https://i.pravatar.cc/150?img=33'),
                  ),
                  const SizedBox(height: 12),
                  const Text(
                    'Sam Mukasa',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w800,
                      color: AppColors.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 2),
                  const Text(
                    '@sam_mukasa',
                    style: TextStyle(fontSize: 14, color: AppColors.textSecondary),
                  ),
                  const SizedBox(height: 4),
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                    decoration: BoxDecoration(
                      color: AppColors.accentGreen.withValues(alpha: 0.12),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: const Text(
                      'Student',
                      style: TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                        color: AppColors.accentGreen,
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      _buildFollowCount('128', 'Following'),
                      const SizedBox(width: 20),
                      _buildFollowCount('56', 'Followers'),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),
            const Divider(color: AppColors.divider),
            // Menu items
            Expanded(
              child: ListView(
                padding: const EdgeInsets.symmetric(vertical: 4),
                children: [
                  _buildMenuItem(
                    icon: Icons.person_outline,
                    label: 'Profile',
                    onTap: () => _navigateTo(const ProfileScreen()),
                  ),
                  _buildMenuItem(
                    icon: Icons.people_outline,
                    label: 'Communities',
                    onTap: () => _navigateTo(const CommunitiesScreen()),
                  ),
                  _buildMenuItem(
                    icon: Icons.bookmark_border,
                    label: 'Bookmarks',
                    onTap: () => _navigateTo(const BookmarksScreen()),
                  ),
                  const Divider(
                      color: AppColors.divider, indent: 20, endIndent: 20),
                  // UICT-Specific Features
                  Padding(
                    padding:
                        const EdgeInsets.only(left: 20, top: 8, bottom: 4),
                    child: Text(
                      'CAMPUS',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                        color: AppColors.textSecondary.withValues(alpha: 0.7),
                        letterSpacing: 1.2,
                      ),
                    ),
                  ),
                  _buildMenuItem(
                    icon: Icons.store_outlined,
                    label: 'Marketplace',
                    onTap: () => _navigateTo(const MarketplaceScreen()),
                    badge: 'New',
                  ),
                  _buildMenuItem(
                    icon: Icons.event_outlined,
                    label: 'Events',
                    onTap: () => _navigateTo(const EventsScreen()),
                  ),
                  _buildMenuItem(
                    icon: Icons.folder_outlined,
                    label: 'Document Center',
                    onTap: () => _navigateTo(const DocumentsScreen()),
                  ),
                  _buildMenuItem(
                    icon: Icons.feedback_outlined,
                    label: 'Suggestion Box',
                    onTap: () => _navigateTo(const SuggestionBoxScreen()),
                  ),
                  _buildMenuItem(
                    icon: Icons.map_outlined,
                    label: 'Campus Map',
                    onTap: () => _navigateTo(const CampusMapScreen()),
                  ),
                  const Divider(
                      color: AppColors.divider, indent: 20, endIndent: 20),
                  _buildMenuItem(
                    icon: Icons.settings_outlined,
                    label: 'Settings & Privacy',
                    onTap: () => _navigateTo(const SettingsScreen()),
                  ),
                ],
              ),
            ),
            // Dark mode toggle
            const Divider(color: AppColors.divider),
            Padding(
              padding:
                  const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Icon(
                        _isDarkMode
                            ? Icons.dark_mode
                            : Icons.dark_mode_outlined,
                        color: AppColors.textPrimary,
                        size: 24,
                      ),
                      const SizedBox(width: 12),
                      const Text(
                        'Dark Mode',
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w500,
                          color: AppColors.textPrimary,
                        ),
                      ),
                    ],
                  ),
                  Switch(
                    value: _isDarkMode,
                    onChanged: (v) => setState(() => _isDarkMode = v),
                    activeColor: AppColors.primaryBlue,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFollowCount(String count, String label) {
    return Row(
      children: [
        Text(count,
            style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w700,
                color: AppColors.textPrimary)),
        const SizedBox(width: 4),
        Text(label,
            style:
                const TextStyle(fontSize: 14, color: AppColors.textSecondary)),
      ],
    );
  }

  Widget _buildMenuItem({
    required IconData icon,
    required String label,
    required VoidCallback onTap,
    String? badge,
  }) {
    return ListTile(
      leading: Icon(icon, color: AppColors.textPrimary, size: 26),
      title: Row(
        children: [
          Text(label,
              style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: AppColors.textPrimary)),
          if (badge != null) ...[
            const SizedBox(width: 8),
            Container(
              padding:
                  const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
              decoration: BoxDecoration(
                color: AppColors.gold,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(badge,
                  style: const TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.w700,
                      color: Colors.white)),
            ),
          ],
        ],
      ),
      contentPadding: const EdgeInsets.symmetric(horizontal: 20),
      onTap: onTap,
    );
  }
}
