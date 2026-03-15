import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:uict_connect/utils/app_theme.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  final TextEditingController _searchController = TextEditingController();

  final List<String> _tabs = [
    'For You',
    'Trending',
    'News',
    'Campus',
    'Events',
  ];

  final List<_TrendingItem> _forYouItems = [
    _TrendingItem(
      category: 'Campus Life',
      headline: 'New Student Union Building Opens Next Month',
      postCount: '2.5K posts',
    ),
    _TrendingItem(
      category: 'Technology',
      headline: 'UICT Hackathon 2026 Registration Now Open',
      postCount: '1.8K posts',
    ),
    _TrendingItem(
      category: 'Academics',
      headline: 'Semester II Exam Timetable Released',
      postCount: '5.2K posts',
    ),
    _TrendingItem(
      category: 'Sports',
      headline: 'UICT Wins Regional Football Tournament',
      postCount: '3.1K posts',
    ),
    _TrendingItem(
      category: 'Events',
      headline: 'Annual Cultural Gala Night - March 22nd',
      postCount: '890 posts',
    ),
  ];

  final List<_TrendingItem> _trendingItems = [
    _TrendingItem(
      category: 'Trending in UICT',
      headline: '#UICTHackathon2026',
      postCount: '4.1K posts',
    ),
    _TrendingItem(
      category: 'Trending in Campus',
      headline: '#ExamSeason',
      postCount: '6.3K posts',
    ),
    _TrendingItem(
      category: 'Trending in Tech',
      headline: 'AI Lab Grand Opening',
      postCount: '1.2K posts',
    ),
    _TrendingItem(
      category: 'Trending in Sports',
      headline: '#UICTFootball',
      postCount: '2.7K posts',
    ),
    _TrendingItem(
      category: 'Trending in UICT',
      headline: 'Library 24-Hour Access Approved',
      postCount: '980 posts',
    ),
  ];

  final List<_TrendingItem> _newsItems = [
    _TrendingItem(
      category: 'University News',
      headline: 'UICT Ranked Among Top 10 Tech Universities',
      postCount: '7.4K posts',
    ),
    _TrendingItem(
      category: 'Policy Update',
      headline: 'New Scholarship Program Announced for 2026',
      postCount: '3.6K posts',
    ),
    _TrendingItem(
      category: 'Research',
      headline: 'UICT Research Team Publishes Groundbreaking AI Paper',
      postCount: '1.5K posts',
    ),
    _TrendingItem(
      category: 'Administration',
      headline: 'New Vice Chancellor Appointed',
      postCount: '2.9K posts',
    ),
  ];

  final List<_TrendingItem> _campusItems = [
    _TrendingItem(
      category: 'Hostel Life',
      headline: 'New Wi-Fi Upgrade Across All Hostels',
      postCount: '4.8K posts',
    ),
    _TrendingItem(
      category: 'Cafeteria',
      headline: 'Student-Run Coffee Shop Opens in Block C',
      postCount: '1.1K posts',
    ),
    _TrendingItem(
      category: 'Infrastructure',
      headline: 'New Computer Lab with 200 Workstations',
      postCount: '2.3K posts',
    ),
    _TrendingItem(
      category: 'Security',
      headline: 'Campus ID Card System Goes Digital',
      postCount: '1.7K posts',
    ),
  ];

  final List<_TrendingItem> _eventsItems = [
    _TrendingItem(
      category: 'Cultural',
      headline: 'Annual Cultural Gala Night - March 22nd',
      postCount: '890 posts',
    ),
    _TrendingItem(
      category: 'Tech Event',
      headline: 'Google Developer Student Club Workshop',
      postCount: '2.1K posts',
    ),
    _TrendingItem(
      category: 'Career',
      headline: 'Campus Recruitment Drive - April 5th',
      postCount: '3.4K posts',
    ),
    _TrendingItem(
      category: 'Sports',
      headline: 'Inter-University Cricket Tournament Starts Friday',
      postCount: '1.6K posts',
    ),
    _TrendingItem(
      category: 'Workshop',
      headline: 'Flutter & Firebase Bootcamp - Register Now',
      postCount: '760 posts',
    ),
  ];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: _tabs.length, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    _searchController.dispose();
    super.dispose();
  }

  List<_TrendingItem> _getItemsForTab(int index) {
    switch (index) {
      case 0:
        return _forYouItems;
      case 1:
        return _trendingItems;
      case 2:
        return _newsItems;
      case 3:
        return _campusItems;
      case 4:
        return _eventsItems;
      default:
        return _forYouItems;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: NestedScrollView(
        headerSliverBuilder: (context, innerBoxIsScrolled) {
          return [
            SliverAppBar(
              floating: true,
              snap: true,
              titleSpacing: 0,
              title: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Row(
                  children: [
                    const CircleAvatar(
                      radius: 16,
                      backgroundColor: AppColors.primaryBlue,
                      child: Text(
                        'U',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 14,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Container(
                        height: 40,
                        decoration: BoxDecoration(
                          color: AppColors.surface,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: TextField(
                          controller: _searchController,
                          decoration: InputDecoration(
                            hintText: 'Search UICT Connect',
                            hintStyle: GoogleFonts.inter(
                              fontSize: 14,
                              color: AppColors.textHint,
                            ),
                            prefixIcon: const Icon(
                              Icons.search,
                              size: 20,
                              color: AppColors.textHint,
                            ),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(20),
                              borderSide: BorderSide.none,
                            ),
                            filled: true,
                            fillColor: AppColors.surface,
                            contentPadding: const EdgeInsets.symmetric(
                              vertical: 8,
                            ),
                          ),
                          style: GoogleFonts.inter(fontSize: 14),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Icon(
                      Icons.settings_outlined,
                      color: AppColors.textPrimary,
                      size: 22,
                    ),
                  ],
                ),
              ),
              bottom: TabBar(
                controller: _tabController,
                isScrollable: true,
                tabAlignment: TabAlignment.start,
                dividerColor: AppColors.divider,
                indicatorSize: TabBarIndicatorSize.label,
                padding: const EdgeInsets.symmetric(horizontal: 8),
                tabs: _tabs.map((tab) => Tab(text: tab)).toList(),
              ),
            ),
          ];
        },
        body: TabBarView(
          controller: _tabController,
          children: List.generate(_tabs.length, (index) {
            return _TrendingList(items: _getItemsForTab(index));
          }),
        ),
      ),
    );
  }
}

class _TrendingList extends StatelessWidget {
  final List<_TrendingItem> items;

  const _TrendingList({required this.items});

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      padding: EdgeInsets.zero,
      itemCount: items.length,
      separatorBuilder: (context, index) => const Divider(),
      itemBuilder: (context, index) {
        final item = items[index];
        return _TrendingCard(item: item, rank: index + 1);
      },
    );
  }
}

class _TrendingCard extends StatelessWidget {
  final _TrendingItem item;
  final int rank;

  const _TrendingCard({required this.item, required this.rank});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {},
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Text(
                        '${item.category}',
                        style: GoogleFonts.inter(
                          fontSize: 13,
                          fontWeight: FontWeight.w400,
                          color: AppColors.textSecondary,
                        ),
                      ),
                      const Spacer(),
                      Icon(
                        Icons.more_horiz,
                        size: 18,
                        color: AppColors.textSecondary,
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(
                    item.headline,
                    style: GoogleFonts.inter(
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                      color: AppColors.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    item.postCount,
                    style: GoogleFonts.inter(
                      fontSize: 13,
                      fontWeight: FontWeight.w400,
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

class _TrendingItem {
  final String category;
  final String headline;
  final String postCount;

  _TrendingItem({
    required this.category,
    required this.headline,
    required this.postCount,
  });
}
