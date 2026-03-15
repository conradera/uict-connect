import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:uict_connect/utils/app_theme.dart';

class NotificationsScreen extends StatefulWidget {
  const NotificationsScreen({super.key});

  @override
  State<NotificationsScreen> createState() => _NotificationsScreenState();
}

class _NotificationsScreenState extends State<NotificationsScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  final List<_NotificationItem> _allNotifications = [
    _NotificationItem(
      type: NotificationType.like,
      userName: 'UICT Official',
      avatarLetter: 'U',
      avatarColor: AppColors.primaryBlue,
      description: 'liked your post about the new campus library hours',
      timeAgo: '2m',
    ),
    _NotificationItem(
      type: NotificationType.repost,
      userName: 'Sarah Nakamya',
      avatarLetter: 'S',
      avatarColor: AppColors.accentGreen,
      description: 'reposted your post about Hackathon 2026 prep tips',
      timeAgo: '15m',
    ),
    _NotificationItem(
      type: NotificationType.follow,
      userName: 'Tech Club UICT',
      avatarLetter: 'T',
      avatarColor: AppColors.skyBlue,
      description: 'followed you',
      timeAgo: '32m',
    ),
    _NotificationItem(
      type: NotificationType.mention,
      userName: 'David Okello',
      avatarLetter: 'D',
      avatarColor: AppColors.gold,
      description: 'mentioned you in a post about the group project deadline',
      timeAgo: '1h',
    ),
    _NotificationItem(
      type: NotificationType.like,
      userName: 'Grace Auma',
      avatarLetter: 'G',
      avatarColor: AppColors.lightBlue,
      description: 'liked your post about Semester II exam prep',
      timeAgo: '1h',
    ),
    _NotificationItem(
      type: NotificationType.follow,
      userName: 'UICT Sports Council',
      avatarLetter: 'S',
      avatarColor: AppColors.accentGreen,
      description: 'followed you',
      timeAgo: '2h',
    ),
    _NotificationItem(
      type: NotificationType.repost,
      userName: 'Kevin Mugisha',
      avatarLetter: 'K',
      avatarColor: AppColors.primaryBlue,
      description: 'reposted your post about the Flutter bootcamp',
      timeAgo: '3h',
    ),
    _NotificationItem(
      type: NotificationType.like,
      userName: 'CS Department',
      avatarLetter: 'C',
      avatarColor: AppColors.skyBlue,
      description: 'liked your post about the AI research presentation',
      timeAgo: '4h',
    ),
    _NotificationItem(
      type: NotificationType.mention,
      userName: 'Amina Hassan',
      avatarLetter: 'A',
      avatarColor: AppColors.gold,
      description: 'mentioned you: "Great work on the UI design @you!"',
      timeAgo: '5h',
    ),
    _NotificationItem(
      type: NotificationType.follow,
      userName: 'GDSC UICT',
      avatarLetter: 'G',
      avatarColor: AppColors.lightBlue,
      description: 'followed you',
      timeAgo: '6h',
    ),
    _NotificationItem(
      type: NotificationType.like,
      userName: 'Emmanuel Tusiime',
      avatarLetter: 'E',
      avatarColor: AppColors.accentGreen,
      description: 'liked your post about the cultural gala preparations',
      timeAgo: '8h',
    ),
    _NotificationItem(
      type: NotificationType.repost,
      userName: 'UICT Official',
      avatarLetter: 'U',
      avatarColor: AppColors.primaryBlue,
      description: 'reposted your post about campus Wi-Fi improvements',
      timeAgo: '12h',
    ),
  ];

  List<_NotificationItem> get _verifiedNotifications =>
      _allNotifications.where((n) {
        return n.userName == 'UICT Official' ||
            n.userName == 'Tech Club UICT' ||
            n.userName == 'UICT Sports Council' ||
            n.userName == 'CS Department' ||
            n.userName == 'GDSC UICT';
      }).toList();

  List<_NotificationItem> get _mentionNotifications =>
      _allNotifications
          .where((n) => n.type == NotificationType.mention)
          .toList();

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Notifications',
          style: GoogleFonts.inter(
            fontSize: 18,
            fontWeight: FontWeight.w700,
            color: AppColors.textPrimary,
          ),
        ),
        centerTitle: true,
        bottom: TabBar(
          controller: _tabController,
          dividerColor: AppColors.divider,
          indicatorSize: TabBarIndicatorSize.label,
          tabs: const [
            Tab(text: 'All'),
            Tab(text: 'Verified'),
            Tab(text: 'Mentions'),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _NotificationList(items: _allNotifications),
          _NotificationList(items: _verifiedNotifications),
          _NotificationList(items: _mentionNotifications),
        ],
      ),
    );
  }
}

class _NotificationList extends StatelessWidget {
  final List<_NotificationItem> items;

  const _NotificationList({required this.items});

  @override
  Widget build(BuildContext context) {
    if (items.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.notifications_none_rounded,
              size: 48,
              color: AppColors.textHint,
            ),
            const SizedBox(height: 12),
            Text(
              'No notifications yet',
              style: GoogleFonts.inter(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: AppColors.textSecondary,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              'When you get notifications, they\'ll show up here.',
              style: GoogleFonts.inter(
                fontSize: 14,
                color: AppColors.textHint,
              ),
            ),
          ],
        ),
      );
    }

    return ListView.separated(
      padding: EdgeInsets.zero,
      itemCount: items.length,
      separatorBuilder: (context, index) => const Divider(),
      itemBuilder: (context, index) {
        return _NotificationTile(item: items[index]);
      },
    );
  }
}

class _NotificationTile extends StatelessWidget {
  final _NotificationItem item;

  const _NotificationTile({required this.item});

  IconData get _typeIcon {
    switch (item.type) {
      case NotificationType.like:
        return Icons.favorite;
      case NotificationType.repost:
        return Icons.repeat;
      case NotificationType.follow:
        return Icons.person_add;
      case NotificationType.mention:
        return Icons.alternate_email;
    }
  }

  Color get _typeColor {
    switch (item.type) {
      case NotificationType.like:
        return AppColors.like;
      case NotificationType.repost:
        return AppColors.repost;
      case NotificationType.follow:
        return AppColors.lightBlue;
      case NotificationType.mention:
        return AppColors.lightBlue;
    }
  }

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {},
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Type icon
            Padding(
              padding: const EdgeInsets.only(top: 2),
              child: Icon(
                _typeIcon,
                size: 28,
                color: _typeColor,
              ),
            ),
            const SizedBox(width: 12),
            // Avatar and content
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Avatar
                  CircleAvatar(
                    radius: 18,
                    backgroundColor: item.avatarColor,
                    child: Text(
                      item.avatarLetter,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                  const SizedBox(height: 6),
                  // Description
                  RichText(
                    text: TextSpan(
                      children: [
                        TextSpan(
                          text: item.userName,
                          style: GoogleFonts.inter(
                            fontSize: 14,
                            fontWeight: FontWeight.w700,
                            color: AppColors.textPrimary,
                          ),
                        ),
                        TextSpan(
                          text: ' ${item.description}',
                          style: GoogleFonts.inter(
                            fontSize: 14,
                            fontWeight: FontWeight.w400,
                            color: AppColors.textPrimary,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 4),
                  // Time ago
                  Text(
                    item.timeAgo,
                    style: GoogleFonts.inter(
                      fontSize: 13,
                      color: AppColors.textSecondary,
                    ),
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

enum NotificationType { like, repost, follow, mention }

class _NotificationItem {
  final NotificationType type;
  final String userName;
  final String avatarLetter;
  final Color avatarColor;
  final String description;
  final String timeAgo;

  _NotificationItem({
    required this.type,
    required this.userName,
    required this.avatarLetter,
    required this.avatarColor,
    required this.description,
    required this.timeAgo,
  });
}
