import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:uict_connect/utils/app_theme.dart';
import 'package:uict_connect/models/post_model.dart';
import 'package:uict_connect/widgets/post_card.dart';

class PostDetailScreen extends StatelessWidget {
  final PostModel post;

  const PostDetailScreen({super.key, required this.post});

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
    final timeFormat = DateFormat('h:mm a');
    final dateFormat = DateFormat('MMM d, yyyy');
    final formattedTime = timeFormat.format(post.createdAt);
    final formattedDate = dateFormat.format(post.createdAt);

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text('Post'),
      ),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Full post header
                  Padding(
                    padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
                    child: Row(
                      children: [
                        CircleAvatar(
                          radius: 24,
                          backgroundColor: AppColors.surface,
                          backgroundImage:
                              NetworkImage(post.authorAvatar),
                          onBackgroundImageError: (_, __) {},
                          child: const Icon(Icons.person,
                              color: AppColors.textHint),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Flexible(
                                    child: Text(
                                      post.authorName,
                                      style: const TextStyle(
                                        fontWeight: FontWeight.w700,
                                        fontSize: 16,
                                        color: AppColors.textPrimary,
                                      ),
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ),
                                  if (post.isVerified) ...[
                                    const SizedBox(width: 4),
                                    const Icon(Icons.verified,
                                        color: Color(0xFF1DA1F2), size: 18),
                                  ],
                                ],
                              ),
                              Text(
                                post.authorUsername,
                                style: const TextStyle(
                                  fontSize: 14,
                                  color: AppColors.textSecondary,
                                ),
                              ),
                            ],
                          ),
                        ),
                        IconButton(
                          icon: const Icon(Icons.more_horiz),
                          color: AppColors.textSecondary,
                          onPressed: () {},
                        ),
                      ],
                    ),
                  ),

                  // Post content (larger text)
                  Padding(
                    padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
                    child: Text(
                      post.content,
                      style: const TextStyle(
                        fontSize: 17,
                        color: AppColors.textPrimary,
                        height: 1.5,
                      ),
                    ),
                  ),

                  // Optional image
                  if (post.imageUrl != null) ...[
                    const SizedBox(height: 12),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(12),
                        child: Image.network(
                          post.imageUrl!,
                          width: double.infinity,
                          height: 220,
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) {
                            return Container(
                              width: double.infinity,
                              height: 220,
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
                      ),
                    ),
                  ],

                  // Time and date
                  Padding(
                    padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
                    child: Text(
                      '$formattedTime \u00B7 $formattedDate',
                      style: const TextStyle(
                        fontSize: 15,
                        color: AppColors.textSecondary,
                      ),
                    ),
                  ),

                  const SizedBox(height: 12),
                  const Divider(
                      height: 0.5, thickness: 0.5, color: AppColors.divider),

                  // Stats row
                  Padding(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 16, vertical: 12),
                    child: Row(
                      children: [
                        _buildStatItem(post.reposts, 'Reposts'),
                        const SizedBox(width: 20),
                        _buildStatItem(post.likes, 'Likes'),
                        const SizedBox(width: 20),
                        _buildStatItem(post.views, 'Views'),
                      ],
                    ),
                  ),

                  const Divider(
                      height: 0.5, thickness: 0.5, color: AppColors.divider),

                  // Action row
                  Padding(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 32, vertical: 8),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        IconButton(
                          icon: const Icon(Icons.chat_bubble_outline, size: 22),
                          color: AppColors.textSecondary,
                          onPressed: () {},
                        ),
                        IconButton(
                          icon: const Icon(Icons.repeat, size: 22),
                          color: post.isReposted
                              ? AppColors.repost
                              : AppColors.textSecondary,
                          onPressed: () {},
                        ),
                        IconButton(
                          icon: Icon(
                            post.isLiked
                                ? Icons.favorite
                                : Icons.favorite_border,
                            size: 22,
                          ),
                          color: post.isLiked
                              ? AppColors.like
                              : AppColors.textSecondary,
                          onPressed: () {},
                        ),
                        IconButton(
                          icon: Icon(
                            post.isBookmarked
                                ? Icons.bookmark
                                : Icons.bookmark_border,
                            size: 22,
                          ),
                          color: post.isBookmarked
                              ? AppColors.primaryBlue
                              : AppColors.textSecondary,
                          onPressed: () {},
                        ),
                        IconButton(
                          icon: const Icon(Icons.upload_outlined, size: 22),
                          color: AppColors.textSecondary,
                          onPressed: () {},
                        ),
                      ],
                    ),
                  ),

                  const Divider(
                      height: 0.5, thickness: 0.5, color: AppColors.divider),

                  // Replies section header
                  const Padding(
                    padding: EdgeInsets.fromLTRB(16, 16, 16, 8),
                    child: Text(
                      'Replies',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                        color: AppColors.textPrimary,
                      ),
                    ),
                  ),

                  // Sample reply cards
                  ..._buildSampleReplies(),

                  const SizedBox(height: 80),
                ],
              ),
            ),
          ),

          // Bottom reply bar
          _buildReplyBar(context),
        ],
      ),
    );
  }

  Widget _buildStatItem(int count, String label) {
    return Row(
      children: [
        Text(
          _formatCount(count),
          style: const TextStyle(
            fontWeight: FontWeight.w700,
            fontSize: 14,
            color: AppColors.textPrimary,
          ),
        ),
        const SizedBox(width: 4),
        Text(
          label,
          style: const TextStyle(
            fontSize: 14,
            color: AppColors.textSecondary,
          ),
        ),
      ],
    );
  }

  List<Widget> _buildSampleReplies() {
    final replies = [
      PostModel(
        id: 'r1',
        authorName: 'John Okot',
        authorUsername: '@john_okot',
        authorAvatar: 'https://i.pravatar.cc/150?img=30',
        content: 'This is amazing! Thanks for sharing this with us.',
        createdAt: DateTime.now().subtract(const Duration(hours: 1)),
        comments: 2,
        reposts: 1,
        likes: 15,
        views: 120,
      ),
      PostModel(
        id: 'r2',
        authorName: 'Faith Namutebi',
        authorUsername: '@faith_n',
        authorAvatar: 'https://i.pravatar.cc/150?img=32',
        content:
            'Great to see this kind of content on UICT Connect. Keep it up!',
        createdAt: DateTime.now().subtract(const Duration(minutes: 45)),
        comments: 0,
        reposts: 0,
        likes: 8,
        views: 56,
      ),
      PostModel(
        id: 'r3',
        authorName: 'Peter Wasswa',
        authorUsername: '@peter_w',
        authorAvatar: 'https://i.pravatar.cc/150?img=35',
        content:
            'I was just talking about this with my classmates. Very timely!',
        createdAt: DateTime.now().subtract(const Duration(minutes: 20)),
        comments: 1,
        reposts: 0,
        likes: 5,
        views: 34,
      ),
    ];

    return replies
        .map((reply) => PostCard(
              post: reply,
              onTap: () {},
            ))
        .toList();
  }

  Widget _buildReplyBar(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: AppColors.background,
        border: Border(
          top: BorderSide(color: AppColors.divider, width: 0.5),
        ),
      ),
      padding: EdgeInsets.only(
        left: 16,
        right: 8,
        top: 8,
        bottom: MediaQuery.of(context).padding.bottom + 8,
      ),
      child: Row(
        children: [
          const CircleAvatar(
            radius: 16,
            backgroundColor: AppColors.surface,
            backgroundImage:
                NetworkImage('https://i.pravatar.cc/150?img=3'),
            child: Icon(Icons.person, size: 18, color: AppColors.textHint),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              decoration: BoxDecoration(
                color: AppColors.surface,
                borderRadius: BorderRadius.circular(20),
              ),
              child: const Text(
                'Post your reply',
                style: TextStyle(
                  color: AppColors.textHint,
                  fontSize: 15,
                ),
              ),
            ),
          ),
          const SizedBox(width: 8),
          TextButton(
            onPressed: () {},
            style: TextButton.styleFrom(
              foregroundColor: AppColors.primaryBlue,
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
              backgroundColor: AppColors.primaryBlue.withOpacity(0.1),
            ),
            child: const Text(
              'Reply',
              style: TextStyle(fontWeight: FontWeight.w700),
            ),
          ),
        ],
      ),
    );
  }
}
