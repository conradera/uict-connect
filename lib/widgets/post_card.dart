import 'package:flutter/material.dart';
import 'package:uict_connect/utils/app_theme.dart';
import 'package:uict_connect/models/post_model.dart';

class PostCard extends StatelessWidget {
  final PostModel post;
  final VoidCallback? onTap;
  final bool isDetailView;

  const PostCard({
    super.key,
    required this.post,
    this.onTap,
    this.isDetailView = false,
  });

  String _formatCount(int count) {
    if (count >= 1000000) {
      return '${(count / 1000000).toStringAsFixed(1)}M';
    } else if (count >= 1000) {
      return '${(count / 1000).toStringAsFixed(1)}K';
    }
    return count.toString();
  }

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Avatar
                _buildAvatar(),
                const SizedBox(width: 12),
                // Content column
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Author row
                      _buildAuthorRow(),
                      const SizedBox(height: 4),
                      // Post content
                      Text(
                        post.content,
                        style: TextStyle(
                          fontSize: isDetailView ? 17 : 15,
                          color: AppColors.textPrimary,
                          height: 1.4,
                        ),
                      ),
                      // Optional image
                      if (post.imageUrl != null) ...[
                        const SizedBox(height: 12),
                        _buildPostImage(),
                      ],
                      const SizedBox(height: 12),
                      // Action row
                      _buildActionRow(),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const Divider(height: 0.5, thickness: 0.5, color: AppColors.divider),
        ],
      ),
    );
  }

  Widget _buildAvatar() {
    return CircleAvatar(
      radius: isDetailView ? 24 : 20,
      backgroundColor: AppColors.surface,
      backgroundImage: NetworkImage(post.authorAvatar),
      onBackgroundImageError: (_, __) {},
      child: const Icon(Icons.person, color: AppColors.textHint),
    );
  }

  Widget _buildAuthorRow() {
    return Row(
      children: [
        Flexible(
          child: Text(
            post.authorName,
            style: const TextStyle(
              fontWeight: FontWeight.w700,
              fontSize: 15,
              color: AppColors.textPrimary,
            ),
            overflow: TextOverflow.ellipsis,
          ),
        ),
        if (post.isVerified) ...[
          const SizedBox(width: 4),
          const Icon(Icons.verified, color: Color(0xFF1DA1F2), size: 16),
        ],
        const SizedBox(width: 4),
        Flexible(
          child: Text(
            post.authorUsername,
            style: const TextStyle(
              fontSize: 14,
              color: AppColors.textSecondary,
            ),
            overflow: TextOverflow.ellipsis,
          ),
        ),
        const SizedBox(width: 4),
        const Text(
          '\u00B7',
          style: TextStyle(
            color: AppColors.textSecondary,
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(width: 4),
        Text(
          post.timeAgo,
          style: const TextStyle(
            fontSize: 14,
            color: AppColors.textSecondary,
          ),
        ),
      ],
    );
  }

  Widget _buildPostImage() {
    return ClipRRect(
      borderRadius: BorderRadius.circular(12),
      child: Image.network(
        post.imageUrl!,
        width: double.infinity,
        height: 200,
        fit: BoxFit.cover,
        loadingBuilder: (context, child, loadingProgress) {
          if (loadingProgress == null) return child;
          return Container(
            width: double.infinity,
            height: 200,
            decoration: BoxDecoration(
              color: AppColors.surface,
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Center(
              child: CircularProgressIndicator(
                strokeWidth: 2,
                color: AppColors.primaryBlue,
              ),
            ),
          );
        },
        errorBuilder: (context, error, stackTrace) {
          return Container(
            width: double.infinity,
            height: 200,
            decoration: BoxDecoration(
              color: AppColors.surface,
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Center(
              child: Icon(
                Icons.broken_image_outlined,
                color: AppColors.textHint,
                size: 40,
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildActionRow() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        _buildActionButton(
          icon: Icons.chat_bubble_outline,
          count: post.comments,
          color: AppColors.textSecondary,
        ),
        _buildActionButton(
          icon: Icons.repeat,
          count: post.reposts,
          color: post.isReposted ? AppColors.repost : AppColors.textSecondary,
        ),
        _buildActionButton(
          icon: post.isLiked ? Icons.favorite : Icons.favorite_border,
          count: post.likes,
          color: post.isLiked ? AppColors.like : AppColors.textSecondary,
        ),
        _buildActionButton(
          icon: Icons.bar_chart,
          count: post.views,
          color: AppColors.textSecondary,
        ),
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              post.isBookmarked ? Icons.bookmark : Icons.bookmark_border,
              size: 18,
              color: post.isBookmarked
                  ? AppColors.primaryBlue
                  : AppColors.textSecondary,
            ),
            const SizedBox(width: 12),
            const Icon(
              Icons.upload_outlined,
              size: 18,
              color: AppColors.textSecondary,
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildActionButton({
    required IconData icon,
    required int count,
    required Color color,
  }) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 18, color: color),
        const SizedBox(width: 4),
        Text(
          _formatCount(count),
          style: TextStyle(
            fontSize: 13,
            color: color,
          ),
        ),
      ],
    );
  }
}
