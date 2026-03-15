import 'package:flutter/material.dart';
import 'package:uict_connect/utils/app_theme.dart';

class _CommunityData {
  final String name;
  final String memberCount;
  final String category;
  final IconData icon;
  final Color color;
  final bool isJoined;

  const _CommunityData({
    required this.name,
    required this.memberCount,
    required this.category,
    required this.icon,
    required this.color,
    this.isJoined = false,
  });
}

final List<_CommunityData> _allCommunities = [
  _CommunityData(
    name: 'Computer Science UICT',
    memberCount: '1.2K Members',
    category: 'Academic',
    icon: Icons.computer,
    color: AppColors.primaryBlue,
    isJoined: true,
  ),
  _CommunityData(
    name: 'UICT Developers Hub',
    memberCount: '890 Members',
    category: 'Technology',
    icon: Icons.code,
    color: AppColors.accentGreen,
    isJoined: true,
  ),
  _CommunityData(
    name: 'Networking & Security',
    memberCount: '456 Members',
    category: 'Technology',
    icon: Icons.security,
    color: AppColors.gold,
  ),
  _CommunityData(
    name: 'Campus Life',
    memberCount: '2.3K Members',
    category: 'Lifestyle',
    icon: Icons.school,
    color: AppColors.skyBlue,
  ),
  _CommunityData(
    name: 'UICT Sports',
    memberCount: '1.5K Members',
    category: 'Sports',
    icon: Icons.sports_soccer,
    color: AppColors.lightBlue,
    isJoined: true,
  ),
];

class CommunitiesScreen extends StatefulWidget {
  const CommunitiesScreen({super.key});

  @override
  State<CommunitiesScreen> createState() => _CommunitiesScreenState();
}

class _CommunitiesScreenState extends State<CommunitiesScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('Communities'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.search),
            color: AppColors.textPrimary,
            onPressed: () {
              // TODO: Search communities
            },
          ),
          IconButton(
            icon: const Icon(Icons.add),
            color: AppColors.textPrimary,
            onPressed: () {
              // TODO: Create community
            },
          ),
        ],
        bottom: TabBar(
          controller: _tabController,
          indicatorWeight: 3,
          tabs: const [
            Tab(text: 'Home'),
            Tab(text: 'Explore'),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _buildHomeTab(),
          _buildExploreTab(),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // TODO: Create new community
        },
        backgroundColor: AppColors.primaryBlue,
        child: const Icon(Icons.group_add, color: Colors.white),
      ),
    );
  }

  Widget _buildHomeTab() {
    final joinedCommunities =
        _allCommunities.where((c) => c.isJoined).toList();

    if (joinedCommunities.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(
              Icons.people_outline,
              size: 64,
              color: AppColors.textHint,
            ),
            const SizedBox(height: 16),
            const Text(
              'No communities yet',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w700,
                color: AppColors.textPrimary,
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'Join communities to see them here.',
              style: TextStyle(
                fontSize: 15,
                color: AppColors.textSecondary,
              ),
            ),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: () {
                _tabController.animateTo(1);
              },
              style: ElevatedButton.styleFrom(
                minimumSize: const Size(180, 44),
              ),
              child: const Text('Explore Communities'),
            ),
          ],
        ),
      );
    }

    return ListView(
      children: [
        const Padding(
          padding: EdgeInsets.fromLTRB(16, 20, 16, 12),
          child: Text(
            'Your Communities',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w800,
              color: AppColors.textPrimary,
            ),
          ),
        ),
        ...joinedCommunities.map((community) => _buildCommunityTile(community)),
      ],
    );
  }

  Widget _buildExploreTab() {
    final suggestedCommunities =
        _allCommunities.where((c) => !c.isJoined).toList();

    return ListView(
      children: [
        const Padding(
          padding: EdgeInsets.fromLTRB(16, 20, 16, 12),
          child: Text(
            'Discover new Communities',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w800,
              color: AppColors.textPrimary,
            ),
          ),
        ),
        ...suggestedCommunities.map((community) =>
            _buildCommunityTile(community, showJoinButton: true)),
        const SizedBox(height: 24),
        const Padding(
          padding: EdgeInsets.fromLTRB(16, 0, 16, 12),
          child: Text(
            'All Communities',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w800,
              color: AppColors.textPrimary,
            ),
          ),
        ),
        ..._allCommunities.map((community) =>
            _buildCommunityTile(community, showJoinButton: !community.isJoined)),
      ],
    );
  }

  Widget _buildCommunityTile(_CommunityData community,
      {bool showJoinButton = false}) {
    return Column(
      children: [
        ListTile(
          contentPadding:
              const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          leading: Container(
            width: 52,
            height: 52,
            decoration: BoxDecoration(
              color: community.color.withOpacity(0.12),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(
              community.icon,
              color: community.color,
              size: 28,
            ),
          ),
          title: Text(
            community.name,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w700,
              color: AppColors.textPrimary,
            ),
          ),
          subtitle: Padding(
            padding: const EdgeInsets.only(top: 4),
            child: Row(
              children: [
                Text(
                  community.memberCount,
                  style: const TextStyle(
                    fontSize: 13,
                    color: AppColors.textSecondary,
                  ),
                ),
                const SizedBox(width: 8),
                const Text(
                  '\u00B7',
                  style: TextStyle(
                    color: AppColors.textSecondary,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(width: 8),
                Text(
                  community.category,
                  style: const TextStyle(
                    fontSize: 13,
                    color: AppColors.textSecondary,
                  ),
                ),
              ],
            ),
          ),
          trailing: showJoinButton
              ? OutlinedButton(
                  onPressed: () {
                    // TODO: Join community
                  },
                  style: OutlinedButton.styleFrom(
                    foregroundColor: AppColors.primaryBlue,
                    side: const BorderSide(color: AppColors.primaryBlue),
                    minimumSize: const Size(72, 34),
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                  ),
                  child: const Text(
                    'Join',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                )
              : const Icon(
                  Icons.chevron_right,
                  color: AppColors.textSecondary,
                ),
          onTap: () {
            // TODO: Navigate to community detail
          },
        ),
        const Divider(
          height: 0.5,
          thickness: 0.5,
          color: AppColors.divider,
          indent: 84,
        ),
      ],
    );
  }
}
