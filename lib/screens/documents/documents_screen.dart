import 'package:flutter/material.dart';
import 'package:uict_connect/utils/app_theme.dart';

class DocumentsScreen extends StatefulWidget {
  const DocumentsScreen({super.key});

  @override
  State<DocumentsScreen> createState() => _DocumentsScreenState();
}

class _DocumentsScreenState extends State<DocumentsScreen> {
  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = '';

  final List<_DocumentCategory> _categories = [
    _DocumentCategory(
      title: 'Timetables',
      icon: Icons.calendar_today,
      color: AppColors.primaryBlue,
      documents: [
        _DocumentItem(
          name: 'Semester II 2026 Timetable',
          size: '2.4 MB',
          date: '10 Jan 2026',
        ),
        _DocumentItem(
          name: 'Exam Timetable March 2026',
          size: '1.1 MB',
          date: '28 Feb 2026',
        ),
      ],
    ),
    _DocumentCategory(
      title: 'Year Planners',
      icon: Icons.date_range,
      color: AppColors.accentGreen,
      documents: [
        _DocumentItem(
          name: 'Academic Year Planner 2025/2026',
          size: '3.2 MB',
          date: '15 Aug 2025',
        ),
      ],
    ),
    _DocumentCategory(
      title: 'Official Letters',
      icon: Icons.description,
      color: AppColors.gold,
      documents: [
        _DocumentItem(
          name: 'Registration Guidelines',
          size: '540 KB',
          date: '5 Jan 2026',
        ),
        _DocumentItem(
          name: 'Fee Structure 2026',
          size: '780 KB',
          date: '20 Dec 2025',
        ),
      ],
    ),
    _DocumentCategory(
      title: 'Forms',
      icon: Icons.assignment,
      color: AppColors.lightBlue,
      documents: [
        _DocumentItem(
          name: 'Course Registration Form',
          size: '320 KB',
          date: '3 Jan 2026',
        ),
        _DocumentItem(
          name: 'Clearance Form',
          size: '290 KB',
          date: '10 Jan 2026',
        ),
      ],
    ),
  ];

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  List<_DocumentCategory> get _filteredCategories {
    if (_searchQuery.isEmpty) return _categories;
    return _categories
        .map((cat) {
          final filtered = cat.documents
              .where((doc) =>
                  doc.name.toLowerCase().contains(_searchQuery.toLowerCase()))
              .toList();
          if (filtered.isEmpty) return null;
          return _DocumentCategory(
            title: cat.title,
            icon: cat.icon,
            color: cat.color,
            documents: filtered,
          );
        })
        .whereType<_DocumentCategory>()
        .toList();
  }

  void _showDocumentOptions(BuildContext context, _DocumentItem doc) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (context) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 8),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 40,
                  height: 4,
                  margin: const EdgeInsets.only(bottom: 12),
                  decoration: BoxDecoration(
                    color: AppColors.divider,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 16, vertical: 8),
                  child: Text(
                    doc.name,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                      color: AppColors.textPrimary,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
                const Divider(),
                ListTile(
                  leading:
                      const Icon(Icons.download, color: AppColors.primaryBlue),
                  title: const Text('Download'),
                  onTap: () {
                    Navigator.pop(context);
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                          content: Text('Downloading ${doc.name}...')),
                    );
                  },
                ),
                ListTile(
                  leading:
                      const Icon(Icons.share, color: AppColors.accentGreen),
                  title: const Text('Share'),
                  onTap: () {
                    Navigator.pop(context);
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Share coming soon!')),
                    );
                  },
                ),
                ListTile(
                  leading:
                      const Icon(Icons.visibility, color: AppColors.gold),
                  title: const Text('View'),
                  onTap: () {
                    Navigator.pop(context);
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('Opening ${doc.name}...')),
                    );
                  },
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final categories = _filteredCategories;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Document Center'),
        actions: [
          IconButton(
            icon: const Icon(Icons.download),
            onPressed: () {},
          ),
        ],
      ),
      body: Column(
        children: [
          // Search bar
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
            child: TextField(
              controller: _searchController,
              onChanged: (value) {
                setState(() => _searchQuery = value);
              },
              decoration: InputDecoration(
                hintText: 'Search documents...',
                prefixIcon:
                    const Icon(Icons.search, color: AppColors.textHint),
                suffixIcon: _searchQuery.isNotEmpty
                    ? IconButton(
                        icon: const Icon(Icons.clear, size: 20),
                        onPressed: () {
                          _searchController.clear();
                          setState(() => _searchQuery = '');
                        },
                      )
                    : null,
              ),
            ),
          ),
          // Categories
          Expanded(
            child: categories.isEmpty
                ? Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.folder_open,
                            size: 64, color: AppColors.textHint),
                        const SizedBox(height: 12),
                        Text(
                          'No documents found',
                          style: TextStyle(
                            color: AppColors.textSecondary,
                            fontSize: 16,
                          ),
                        ),
                      ],
                    ),
                  )
                : ListView.builder(
                    padding: const EdgeInsets.only(bottom: 24),
                    itemCount: categories.length,
                    itemBuilder: (context, index) {
                      return _buildCategorySection(categories[index]);
                    },
                  ),
          ),
        ],
      ),
    );
  }

  Widget _buildCategorySection(_DocumentCategory category) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: category.color.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(category.icon, size: 20, color: category.color),
              ),
              const SizedBox(width: 10),
              Text(
                category.title,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                  color: AppColors.textPrimary,
                ),
              ),
              const Spacer(),
              Text(
                '${category.documents.length} file${category.documents.length == 1 ? '' : 's'}',
                style: const TextStyle(
                  fontSize: 12,
                  color: AppColors.textSecondary,
                ),
              ),
            ],
          ),
        ),
        ...category.documents.map((doc) => _buildDocumentTile(doc)),
      ],
    );
  }

  Widget _buildDocumentTile(_DocumentItem doc) {
    return InkWell(
      onTap: () => _showDocumentOptions(context, doc),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        child: Row(
          children: [
            Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                color: AppColors.surface,
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Center(
                child: Icon(
                  Icons.insert_drive_file_outlined,
                  color: AppColors.textSecondary,
                  size: 22,
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    doc.name,
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: AppColors.textPrimary,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 2),
                  Text(
                    '${doc.size}  ·  ${doc.date}',
                    style: const TextStyle(
                      fontSize: 12,
                      color: AppColors.textSecondary,
                    ),
                  ),
                ],
              ),
            ),
            IconButton(
              icon: const Icon(
                Icons.download_outlined,
                color: AppColors.primaryBlue,
                size: 22,
              ),
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('Downloading ${doc.name}...')),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

class _DocumentCategory {
  final String title;
  final IconData icon;
  final Color color;
  final List<_DocumentItem> documents;

  const _DocumentCategory({
    required this.title,
    required this.icon,
    required this.color,
    required this.documents,
  });
}

class _DocumentItem {
  final String name;
  final String size;
  final String date;

  const _DocumentItem({
    required this.name,
    required this.size,
    required this.date,
  });
}
