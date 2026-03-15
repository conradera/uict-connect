import 'package:flutter/material.dart';
import 'package:uict_connect/utils/app_theme.dart';
import 'package:uict_connect/screens/messages/chat_screen.dart';

class Conversation {
  final String name;
  final String username;
  final String lastMessage;
  final String time;
  final String avatarUrl;
  final bool isGroup;

  const Conversation({
    required this.name,
    required this.username,
    required this.lastMessage,
    required this.time,
    required this.avatarUrl,
    this.isGroup = false,
  });
}

final List<Conversation> _sampleConversations = [
  const Conversation(
    name: 'Study Group CS301',
    username: '@cs301_group',
    lastMessage: 'David: Does anyone have notes from today\'s lecture?',
    time: '2m',
    avatarUrl: 'https://i.pravatar.cc/150?img=30',
    isGroup: true,
  ),
  const Conversation(
    name: 'Sarah Namukasa',
    username: '@sarah_dev',
    lastMessage: 'See you at the library at 3pm!',
    time: '15m',
    avatarUrl: 'https://i.pravatar.cc/150?img=5',
  ),
  const Conversation(
    name: 'Tech Club UICT',
    username: '@TechClubUICT',
    lastMessage: 'Meeting rescheduled to Friday 4pm',
    time: '1h',
    avatarUrl: 'https://i.pravatar.cc/150?img=8',
    isGroup: true,
  ),
  const Conversation(
    name: 'James Otim',
    username: '@james_otim',
    lastMessage: 'Great game today! \u{1F3C6}',
    time: '3h',
    avatarUrl: 'https://i.pravatar.cc/150?img=12',
  ),
  const Conversation(
    name: 'Grace Achieng',
    username: '@grace_code',
    lastMessage: 'Can you share the project repo link?',
    time: '5h',
    avatarUrl: 'https://i.pravatar.cc/150?img=20',
  ),
];

class MessagesScreen extends StatefulWidget {
  const MessagesScreen({super.key});

  @override
  State<MessagesScreen> createState() => _MessagesScreenState();
}

class _MessagesScreenState extends State<MessagesScreen> {
  final TextEditingController _searchController = TextEditingController();
  List<Conversation> _filteredConversations = _sampleConversations;

  @override
  void initState() {
    super.initState();
    _searchController.addListener(_onSearchChanged);
  }

  void _onSearchChanged() {
    final query = _searchController.text.toLowerCase();
    setState(() {
      if (query.isEmpty) {
        _filteredConversations = _sampleConversations;
      } else {
        _filteredConversations = _sampleConversations
            .where((c) =>
                c.name.toLowerCase().contains(query) ||
                c.username.toLowerCase().contains(query) ||
                c.lastMessage.toLowerCase().contains(query))
            .toList();
      }
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Messages'),
        actions: [
          IconButton(
            icon: const Icon(Icons.edit_outlined),
            onPressed: () {
              // TODO: Compose new message
            },
          ),
        ],
      ),
      body: Column(
        children: [
          // Search bar
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: TextField(
              controller: _searchController,
              decoration: InputDecoration(
                hintText: 'Search Direct Messages',
                prefixIcon: const Icon(
                  Icons.search,
                  color: AppColors.textHint,
                ),
                filled: true,
                fillColor: AppColors.surface,
                contentPadding: const EdgeInsets.symmetric(vertical: 12),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(24),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
          ),
          const Divider(height: 0.5, thickness: 0.5, color: AppColors.divider),
          // Conversation list
          Expanded(
            child: _filteredConversations.isEmpty
                ? Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(
                          Icons.mail_outline,
                          size: 48,
                          color: AppColors.textHint,
                        ),
                        const SizedBox(height: 12),
                        Text(
                          'No messages found',
                          style: TextStyle(
                            fontSize: 16,
                            color: AppColors.textSecondary,
                          ),
                        ),
                      ],
                    ),
                  )
                : ListView.separated(
                    itemCount: _filteredConversations.length,
                    separatorBuilder: (_, __) => const Divider(
                      height: 0.5,
                      thickness: 0.5,
                      color: AppColors.divider,
                      indent: 76,
                    ),
                    itemBuilder: (context, index) {
                      final conversation = _filteredConversations[index];
                      return _ConversationTile(conversation: conversation);
                    },
                  ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // TODO: Compose new message
        },
        child: const Icon(Icons.mail_outline),
      ),
    );
  }
}

class _ConversationTile extends StatelessWidget {
  final Conversation conversation;

  const _ConversationTile({required this.conversation});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => ChatScreen(
              name: conversation.name,
              username: conversation.username,
              avatarUrl: conversation.avatarUrl,
            ),
          ),
        );
      },
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Avatar
            CircleAvatar(
              radius: 24,
              backgroundColor: AppColors.surface,
              backgroundImage: NetworkImage(conversation.avatarUrl),
              onBackgroundImageError: (_, __) {},
              child: conversation.isGroup
                  ? const Icon(Icons.group, color: AppColors.textHint, size: 20)
                  : const Icon(Icons.person, color: AppColors.textHint, size: 20),
            ),
            const SizedBox(width: 12),
            // Text content
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Name row
                  Row(
                    children: [
                      Flexible(
                        child: Text(
                          conversation.name,
                          style: const TextStyle(
                            fontWeight: FontWeight.w700,
                            fontSize: 15,
                            color: AppColors.textPrimary,
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      const SizedBox(width: 4),
                      Flexible(
                        child: Text(
                          conversation.username,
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
                        conversation.time,
                        style: const TextStyle(
                          fontSize: 14,
                          color: AppColors.textSecondary,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  // Last message
                  Text(
                    conversation.lastMessage,
                    style: const TextStyle(
                      fontSize: 14,
                      color: AppColors.textSecondary,
                      height: 1.3,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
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
