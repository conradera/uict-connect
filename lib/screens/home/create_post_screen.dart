import 'package:flutter/material.dart';
import 'package:uict_connect/utils/app_theme.dart';

class CreatePostScreen extends StatefulWidget {
  const CreatePostScreen({super.key});

  @override
  State<CreatePostScreen> createState() => _CreatePostScreenState();
}

class _CreatePostScreenState extends State<CreatePostScreen> {
  final TextEditingController _postController = TextEditingController();
  String _audience = 'Everyone';
  bool _isPostEnabled = false;

  @override
  void initState() {
    super.initState();
    _postController.addListener(() {
      final hasText = _postController.text.trim().isNotEmpty;
      if (hasText != _isPostEnabled) {
        setState(() {
          _isPostEnabled = hasText;
        });
      }
    });
  }

  @override
  void dispose() {
    _postController.dispose();
    super.dispose();
  }

  void _showAudienceSelector() {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (context) {
        return SafeArea(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Padding(
                padding: EdgeInsets.fromLTRB(16, 20, 16, 12),
                child: Text(
                  'Choose audience',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                    color: AppColors.textPrimary,
                  ),
                ),
              ),
              _buildAudienceOption('Everyone', Icons.public, 'Everyone can see this post'),
              _buildAudienceOption('My Department', Icons.school_outlined, 'Only people in your department'),
              _buildAudienceOption('My Community', Icons.people_outline, 'Only community members'),
              const SizedBox(height: 12),
            ],
          ),
        );
      },
    );
  }

  Widget _buildAudienceOption(String title, IconData icon, String subtitle) {
    final isSelected = _audience == title;
    return ListTile(
      leading: Icon(icon, color: isSelected ? AppColors.primaryBlue : AppColors.textSecondary),
      title: Text(
        title,
        style: TextStyle(
          fontWeight: FontWeight.w600,
          color: isSelected ? AppColors.primaryBlue : AppColors.textPrimary,
        ),
      ),
      subtitle: Text(
        subtitle,
        style: const TextStyle(fontSize: 13, color: AppColors.textSecondary),
      ),
      trailing: isSelected
          ? const Icon(Icons.check_circle, color: AppColors.primaryBlue)
          : null,
      onTap: () {
        setState(() {
          _audience = title;
        });
        Navigator.pop(context);
      },
    );
  }

  void _onPost() {
    if (!_isPostEnabled) return;
    // TODO: Submit post logic
    Navigator.pop(context, _postController.text.trim());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        leading: TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text(
            'Cancel',
            style: TextStyle(
              fontSize: 15,
              color: AppColors.textPrimary,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
        leadingWidth: 80,
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 12),
            child: ElevatedButton(
              onPressed: _isPostEnabled ? _onPost : null,
              style: ElevatedButton.styleFrom(
                backgroundColor: _isPostEnabled
                    ? AppColors.primaryBlue
                    : AppColors.primaryBlue.withOpacity(0.5),
                foregroundColor: Colors.white,
                minimumSize: const Size(72, 36),
                padding: const EdgeInsets.symmetric(horizontal: 20),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
                elevation: 0,
              ),
              child: const Text(
                'Post',
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 12),
                  // User avatar and audience selector
                  Row(
                    children: [
                      const CircleAvatar(
                        radius: 22,
                        backgroundColor: AppColors.surface,
                        backgroundImage:
                            NetworkImage('https://i.pravatar.cc/150?img=3'),
                        child: Icon(Icons.person, size: 20, color: AppColors.textHint),
                      ),
                      const SizedBox(width: 12),
                      GestureDetector(
                        onTap: _showAudienceSelector,
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 6,
                          ),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(
                              color: AppColors.primaryBlue,
                              width: 1.5,
                            ),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(
                                _audience,
                                style: const TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w600,
                                  color: AppColors.primaryBlue,
                                ),
                              ),
                              const SizedBox(width: 4),
                              const Icon(
                                Icons.keyboard_arrow_down,
                                size: 18,
                                color: AppColors.primaryBlue,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  // Post text field
                  TextField(
                    controller: _postController,
                    maxLines: null,
                    minLines: 6,
                    autofocus: true,
                    style: const TextStyle(
                      fontSize: 18,
                      color: AppColors.textPrimary,
                      height: 1.5,
                    ),
                    decoration: const InputDecoration(
                      hintText: "What's happening at UICT?",
                      hintStyle: TextStyle(
                        fontSize: 18,
                        color: AppColors.textHint,
                        fontWeight: FontWeight.w400,
                      ),
                      border: InputBorder.none,
                      enabledBorder: InputBorder.none,
                      focusedBorder: InputBorder.none,
                      filled: false,
                      contentPadding: EdgeInsets.zero,
                    ),
                  ),
                ],
              ),
            ),
          ),
          // "Everyone can reply" info row
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Row(
              children: [
                Icon(
                  Icons.public,
                  size: 16,
                  color: AppColors.primaryBlue,
                ),
                const SizedBox(width: 6),
                Text(
                  'Everyone can reply',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                    color: AppColors.primaryBlue,
                  ),
                ),
              ],
            ),
          ),
          const Divider(height: 1, color: AppColors.divider),
          // Bottom toolbar
          SafeArea(
            top: false,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              child: Row(
                children: [
                  IconButton(
                    onPressed: () {
                      // TODO: Pick image from gallery
                    },
                    icon: const Icon(Icons.photo_outlined),
                    color: AppColors.primaryBlue,
                    iconSize: 24,
                  ),
                  IconButton(
                    onPressed: () {
                      // TODO: Open camera
                    },
                    icon: const Icon(Icons.camera_alt_outlined),
                    color: AppColors.primaryBlue,
                    iconSize: 24,
                  ),
                  IconButton(
                    onPressed: () {
                      // TODO: Pick GIF
                    },
                    icon: const Icon(Icons.gif_box_outlined),
                    color: AppColors.primaryBlue,
                    iconSize: 24,
                  ),
                  IconButton(
                    onPressed: () {
                      // TODO: Create poll
                    },
                    icon: const Icon(Icons.poll_outlined),
                    color: AppColors.primaryBlue,
                    iconSize: 24,
                  ),
                  IconButton(
                    onPressed: () {
                      // TODO: Add location
                    },
                    icon: const Icon(Icons.location_on_outlined),
                    color: AppColors.primaryBlue,
                    iconSize: 24,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
