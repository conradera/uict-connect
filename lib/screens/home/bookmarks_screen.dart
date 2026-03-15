import 'package:flutter/material.dart';
import 'package:uict_connect/utils/app_theme.dart';

class BookmarksScreen extends StatelessWidget {
  const BookmarksScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Column(
          children: [
            Text('Bookmarks'),
            Text(
              '@sam_mukasa',
              style: TextStyle(
                fontSize: 13,
                color: AppColors.textSecondary,
                fontWeight: FontWeight.normal,
              ),
            ),
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.more_vert),
            onPressed: () {},
          ),
        ],
      ),
      body: Column(
        children: [
          // Search bar
          Padding(
            padding: const EdgeInsets.all(16),
            child: Container(
              decoration: BoxDecoration(
                color: AppColors.surface,
                borderRadius: BorderRadius.circular(25),
              ),
              child: const TextField(
                decoration: InputDecoration(
                  hintText: 'Search Bookmarks',
                  prefixIcon: Icon(Icons.search, color: AppColors.textSecondary),
                  border: InputBorder.none,
                  contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                ),
              ),
            ),
          ),
          // Bookmark folders
          _buildBookmarkFolder(
            context,
            icon: Icons.bookmark,
            iconColor: AppColors.primaryBlue,
            title: 'All Bookmarks',
          ),
          const Divider(indent: 16, endIndent: 16),
          _buildBookmarkFolder(
            context,
            icon: Icons.bookmark,
            iconColor: AppColors.accentGreen,
            title: 'Study Resources',
          ),
          const Divider(indent: 16, endIndent: 16),
          _buildBookmarkFolder(
            context,
            icon: Icons.bookmark,
            iconColor: AppColors.gold,
            title: 'Events',
          ),
          const Divider(indent: 16, endIndent: 16),
          _buildBookmarkFolder(
            context,
            icon: Icons.bookmark,
            iconColor: Colors.pink,
            title: 'Tech Articles',
          ),
          const Spacer(),
          // FAB-like button
          Padding(
            padding: const EdgeInsets.all(16),
            child: Align(
              alignment: Alignment.bottomRight,
              child: FloatingActionButton(
                onPressed: () {},
                backgroundColor: AppColors.primaryBlue,
                child: const Icon(Icons.create_new_folder_outlined, color: Colors.white),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBookmarkFolder(
    BuildContext context, {
    required IconData icon,
    required Color iconColor,
    required String title,
  }) {
    return ListTile(
      leading: CircleAvatar(
        backgroundColor: iconColor.withValues(alpha: 0.15),
        child: Icon(icon, color: iconColor),
      ),
      title: Text(
        title,
        style: const TextStyle(
          fontWeight: FontWeight.w600,
          fontSize: 16,
        ),
      ),
      trailing: const Icon(Icons.chevron_right, color: AppColors.textSecondary),
      onTap: () {},
    );
  }
}
