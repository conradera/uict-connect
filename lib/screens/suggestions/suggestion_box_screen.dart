import 'package:flutter/material.dart';
import 'package:uict_connect/utils/app_theme.dart';

class SuggestionBoxScreen extends StatefulWidget {
  const SuggestionBoxScreen({super.key});

  @override
  State<SuggestionBoxScreen> createState() => _SuggestionBoxScreenState();
}

class _SuggestionBoxScreenState extends State<SuggestionBoxScreen> {
  bool _isAnonymous = true;
  String _selectedCategory = 'Academic';
  final TextEditingController _suggestionController = TextEditingController();

  final List<String> _categoryOptions = [
    'Academic',
    'Facilities',
    'Services',
    'Security',
    'Other',
  ];

  final List<_SuggestionItem> _recentSuggestions = [
    _SuggestionItem(
      category: 'Facilities',
      text:
          'The campus WiFi is very unreliable especially in Block C and the library. Please consider upgrading the network infrastructure to support more students.',
      upvotes: 84,
      status: 'Under Review',
    ),
    _SuggestionItem(
      category: 'Academic',
      text:
          'Library hours should be extended to 10 PM on weekdays so students can study later, especially during exam season.',
      upvotes: 67,
      status: 'Resolved',
    ),
    _SuggestionItem(
      category: 'Facilities',
      text:
          'The computer lab equipment in Block C is outdated. Some machines take 10+ minutes to boot. We need newer machines for practical sessions.',
      upvotes: 53,
      status: 'Pending',
    ),
    _SuggestionItem(
      category: 'Services',
      text:
          'Please add more food variety at the cafeteria. The current menu is very repetitive and there are no vegetarian options.',
      upvotes: 42,
      status: 'Under Review',
    ),
    _SuggestionItem(
      category: 'Security',
      text:
          'Better lighting is needed along the path between Block D and the main gate for students leaving evening classes.',
      upvotes: 38,
      status: 'Pending',
    ),
  ];

  @override
  void dispose() {
    _suggestionController.dispose();
    super.dispose();
  }

  Color _statusColor(String status) {
    switch (status) {
      case 'Resolved':
        return AppColors.accentGreen;
      case 'Under Review':
        return AppColors.gold;
      case 'Pending':
      default:
        return AppColors.textSecondary;
    }
  }

  Color _categoryColor(String category) {
    switch (category) {
      case 'Academic':
        return AppColors.primaryBlue;
      case 'Facilities':
        return AppColors.lightBlue;
      case 'Services':
        return AppColors.accentGreen;
      case 'Security':
        return Colors.redAccent;
      default:
        return AppColors.gold;
    }
  }

  void _submitSuggestion() {
    if (_suggestionController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please write a suggestion first.')),
      );
      return;
    }
    setState(() {
      _recentSuggestions.insert(
        0,
        _SuggestionItem(
          category: _selectedCategory,
          text: _suggestionController.text.trim(),
          upvotes: 0,
          status: 'Pending',
        ),
      );
      _suggestionController.clear();
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          _isAnonymous
              ? 'Anonymous suggestion submitted!'
              : 'Suggestion submitted!',
        ),
        backgroundColor: AppColors.accentGreen,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Suggestion Box'),
        actions: [
          IconButton(
            icon: const Icon(Icons.info_outline),
            onPressed: () {
              showDialog(
                context: context,
                builder: (_) => AlertDialog(
                  title: const Text('About Suggestion Box'),
                  content: const Text(
                    'This is a platform for UICT students and staff to share '
                    'feedback and ideas with the administration. Suggestions '
                    'are reviewed regularly and you can track their status.',
                  ),
                  actions: [
                    TextButton(
                      onPressed: () => Navigator.pop(context),
                      child: const Text('Got it'),
                    ),
                  ],
                ),
              );
            },
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.only(bottom: 24),
        children: [
          // Header card
          Container(
            margin: const EdgeInsets.all(16),
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  AppColors.primaryBlue,
                  AppColors.lightBlue,
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Row(
              children: [
                const Icon(Icons.campaign, size: 36, color: Colors.white),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: const [
                      Text(
                        'Share your feedback with UICT administration.',
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w700,
                          color: Colors.white,
                        ),
                      ),
                      SizedBox(height: 4),
                      Text(
                        'Your voice matters! Suggestions can be anonymous or identified.',
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.white70,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          // Anonymous toggle
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              children: [
                Icon(
                  _isAnonymous
                      ? Icons.visibility_off
                      : Icons.visibility,
                  size: 20,
                  color: AppColors.textSecondary,
                ),
                const SizedBox(width: 8),
                const Text(
                  'Submit Anonymously',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: AppColors.textPrimary,
                  ),
                ),
                const Spacer(),
                Switch(
                  value: _isAnonymous,
                  onChanged: (val) => setState(() => _isAnonymous = val),
                  activeColor: AppColors.primaryBlue,
                ),
              ],
            ),
          ),

          // Category dropdown
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
            child: DropdownButtonFormField<String>(
              value: _selectedCategory,
              decoration: const InputDecoration(
                labelText: 'Category',
                prefixIcon: Icon(Icons.category_outlined),
              ),
              items: _categoryOptions.map((cat) {
                return DropdownMenuItem(value: cat, child: Text(cat));
              }).toList(),
              onChanged: (val) {
                if (val != null) setState(() => _selectedCategory = val);
              },
            ),
          ),

          // Suggestion text field
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 4, 16, 12),
            child: TextField(
              controller: _suggestionController,
              maxLines: 5,
              decoration: const InputDecoration(
                hintText: 'Write your suggestion...',
                alignLabelWithHint: true,
              ),
            ),
          ),

          // Submit button
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: ElevatedButton(
              onPressed: _submitSuggestion,
              child: const Text('Submit Suggestion'),
            ),
          ),

          // Divider
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 20),
            child: Divider(thickness: 6, color: AppColors.surface),
          ),

          // Recent suggestions
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
            child: Text(
              'Recent Suggestions',
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w800,
                color: AppColors.textPrimary,
              ),
            ),
          ),

          ..._recentSuggestions
              .asMap()
              .entries
              .map((entry) => _buildSuggestionCard(entry.value, entry.key)),
        ],
      ),
    );
  }

  Widget _buildSuggestionCard(_SuggestionItem suggestion, int index) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 5),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      elevation: 0.5,
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Category badge + status
            Row(
              children: [
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: _categoryColor(suggestion.category).withOpacity(0.12),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    suggestion.category,
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w700,
                      color: _categoryColor(suggestion.category),
                    ),
                  ),
                ),
                const Spacer(),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: _statusColor(suggestion.status).withOpacity(0.12),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    suggestion.status,
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w700,
                      color: _statusColor(suggestion.status),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            // Text
            Text(
              suggestion.text,
              style: const TextStyle(
                fontSize: 14,
                color: AppColors.textPrimary,
                height: 1.4,
              ),
              maxLines: 3,
              overflow: TextOverflow.ellipsis,
            ),
            const SizedBox(height: 10),
            // Upvote
            Row(
              children: [
                InkWell(
                  borderRadius: BorderRadius.circular(20),
                  onTap: () {
                    setState(() {
                      _recentSuggestions[index] = _SuggestionItem(
                        category: suggestion.category,
                        text: suggestion.text,
                        upvotes: suggestion.upvotes + 1,
                        status: suggestion.status,
                      );
                    });
                  },
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 10, vertical: 5),
                    decoration: BoxDecoration(
                      border: Border.all(color: AppColors.divider),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(Icons.thumb_up_outlined,
                            size: 16, color: AppColors.primaryBlue),
                        const SizedBox(width: 6),
                        Text(
                          '${suggestion.upvotes}',
                          style: const TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w600,
                            color: AppColors.primaryBlue,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _SuggestionItem {
  final String category;
  final String text;
  final int upvotes;
  final String status;

  const _SuggestionItem({
    required this.category,
    required this.text,
    required this.upvotes,
    required this.status,
  });
}
