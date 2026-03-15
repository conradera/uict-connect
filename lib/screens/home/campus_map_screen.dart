import 'package:flutter/material.dart';
import 'package:uict_connect/utils/app_theme.dart';

class CampusMapScreen extends StatefulWidget {
  const CampusMapScreen({super.key});

  @override
  State<CampusMapScreen> createState() => _CampusMapScreenState();
}

class _CampusMapScreenState extends State<CampusMapScreen> {
  String _selectedFilter = 'All';

  final List<String> _filters = [
    'All',
    'Buildings',
    'Labs',
    'Libraries',
    'Food',
    'Sports',
  ];

  final List<_CampusLocation> _locations = [
    _CampusLocation(
      name: 'Main Administration Block',
      code: 'Block A',
      icon: Icons.business,
      category: 'Buildings',
      color: AppColors.primaryBlue,
    ),
    _CampusLocation(
      name: 'Computer Science Labs',
      code: 'Block C',
      icon: Icons.computer,
      category: 'Labs',
      color: AppColors.lightBlue,
    ),
    _CampusLocation(
      name: 'Library',
      code: 'Central Library',
      icon: Icons.local_library,
      category: 'Libraries',
      color: AppColors.accentGreen,
    ),
    _CampusLocation(
      name: 'Sports Ground',
      code: 'Main Field',
      icon: Icons.sports_soccer,
      category: 'Sports',
      color: Colors.orange,
    ),
    _CampusLocation(
      name: 'Student Cafeteria',
      code: 'Near Block B',
      icon: Icons.restaurant,
      category: 'Food',
      color: Colors.redAccent,
    ),
    _CampusLocation(
      name: 'Lecture Halls',
      code: 'Block D',
      icon: Icons.school,
      category: 'Buildings',
      color: AppColors.gold,
    ),
  ];

  List<_CampusLocation> get _filteredLocations {
    if (_selectedFilter == 'All') return _locations;
    return _locations.where((l) => l.category == _selectedFilter).toList();
  }

  @override
  Widget build(BuildContext context) {
    final locations = _filteredLocations;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Campus Map'),
        actions: [
          IconButton(
            icon: const Icon(Icons.layers_outlined),
            onPressed: () {},
          ),
        ],
      ),
      body: Column(
        children: [
          // Map placeholder
          _buildMapPlaceholder(),
          // Filter chips
          _buildFilterChips(),
          // Locations list
          Expanded(
            child: locations.isEmpty
                ? Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.location_off,
                            size: 48, color: AppColors.textHint),
                        const SizedBox(height: 8),
                        Text(
                          'No locations in this category',
                          style: TextStyle(
                            color: AppColors.textSecondary,
                            fontSize: 14,
                          ),
                        ),
                      ],
                    ),
                  )
                : ListView.separated(
                    padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
                    itemCount: locations.length,
                    separatorBuilder: (_, __) => const Divider(height: 1),
                    itemBuilder: (context, index) {
                      return _buildLocationTile(locations[index]);
                    },
                  ),
          ),
        ],
      ),
    );
  }

  Widget _buildMapPlaceholder() {
    return Container(
      height: 220,
      margin: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        gradient: const LinearGradient(
          colors: [
            Color(0xFF1A5276),
            Color(0xFF2E86C1),
            Color(0xFF5DADE2),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        boxShadow: [
          BoxShadow(
            color: AppColors.primaryBlue.withOpacity(0.3),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Stack(
        children: [
          // Grid pattern overlay
          Positioned.fill(
            child: CustomPaint(painter: _GridPainter()),
          ),
          // Building icons scattered
          Positioned(
            top: 30,
            left: 40,
            child: _buildMapIcon(Icons.business, 'A'),
          ),
          Positioned(
            top: 70,
            left: 120,
            child: _buildMapIcon(Icons.local_library, 'Lib'),
          ),
          Positioned(
            top: 40,
            right: 60,
            child: _buildMapIcon(Icons.computer, 'C'),
          ),
          Positioned(
            bottom: 60,
            left: 70,
            child: _buildMapIcon(Icons.restaurant, 'B'),
          ),
          Positioned(
            bottom: 50,
            right: 50,
            child: _buildMapIcon(Icons.school, 'D'),
          ),
          Positioned(
            top: 110,
            left: 200,
            child: _buildMapIcon(Icons.sports_soccer, ''),
          ),
          // Road lines
          Positioned(
            top: 0,
            bottom: 0,
            left: 0,
            right: 0,
            child: CustomPaint(painter: _RoadPainter()),
          ),
          // Label
          Positioned(
            bottom: 12,
            left: 0,
            right: 0,
            child: Center(
              child: Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.location_on, size: 16, color: Colors.white),
                    SizedBox(width: 4),
                    Text(
                      'UICT Campus - Nakawa',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMapIcon(IconData icon, String label) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 36,
          height: 36,
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.25),
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: Colors.white.withOpacity(0.4)),
          ),
          child: Icon(icon, size: 18, color: Colors.white),
        ),
        if (label.isNotEmpty)
          Padding(
            padding: const EdgeInsets.only(top: 2),
            child: Text(
              label,
              style: TextStyle(
                fontSize: 9,
                fontWeight: FontWeight.w700,
                color: Colors.white.withOpacity(0.9),
              ),
            ),
          ),
      ],
    );
  }

  Widget _buildFilterChips() {
    return SizedBox(
      height: 48,
      child: ListView.separated(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        scrollDirection: Axis.horizontal,
        itemCount: _filters.length,
        separatorBuilder: (_, __) => const SizedBox(width: 8),
        itemBuilder: (context, index) {
          final filter = _filters[index];
          final isSelected = filter == _selectedFilter;
          return ChoiceChip(
            label: Text(filter),
            selected: isSelected,
            onSelected: (_) {
              setState(() => _selectedFilter = filter);
            },
            selectedColor: AppColors.primaryBlue,
            labelStyle: TextStyle(
              color: isSelected ? Colors.white : AppColors.textPrimary,
              fontWeight: FontWeight.w600,
              fontSize: 13,
            ),
            backgroundColor: AppColors.surface,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),
            side: BorderSide(
              color: isSelected ? AppColors.primaryBlue : AppColors.divider,
            ),
            showCheckmark: false,
          );
        },
      ),
    );
  }

  Widget _buildLocationTile(_CampusLocation location) {
    return ListTile(
      contentPadding: const EdgeInsets.symmetric(vertical: 6),
      leading: Container(
        width: 46,
        height: 46,
        decoration: BoxDecoration(
          color: location.color.withOpacity(0.12),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Icon(location.icon, color: location.color, size: 24),
      ),
      title: Text(
        location.name,
        style: const TextStyle(
          fontSize: 15,
          fontWeight: FontWeight.w600,
          color: AppColors.textPrimary,
        ),
      ),
      subtitle: Text(
        location.code,
        style: const TextStyle(
          fontSize: 13,
          color: AppColors.textSecondary,
        ),
      ),
      trailing: Container(
        width: 36,
        height: 36,
        decoration: BoxDecoration(
          color: AppColors.primaryBlue.withOpacity(0.1),
          borderRadius: BorderRadius.circular(18),
        ),
        child: const Icon(
          Icons.directions,
          color: AppColors.primaryBlue,
          size: 20,
        ),
      ),
      onTap: () {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Navigating to ${location.name}...'),
          ),
        );
      },
    );
  }
}

class _CampusLocation {
  final String name;
  final String code;
  final IconData icon;
  final String category;
  final Color color;

  const _CampusLocation({
    required this.name,
    required this.code,
    required this.icon,
    required this.category,
    required this.color,
  });
}

class _GridPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white.withOpacity(0.06)
      ..strokeWidth = 1;
    const spacing = 30.0;
    for (double x = 0; x < size.width; x += spacing) {
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), paint);
    }
    for (double y = 0; y < size.height; y += spacing) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), paint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _RoadPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white.withOpacity(0.12)
      ..strokeWidth = 3
      ..style = PaintingStyle.stroke;

    // Horizontal road
    final path1 = Path()
      ..moveTo(0, size.height * 0.5)
      ..lineTo(size.width, size.height * 0.5);
    canvas.drawPath(path1, paint);

    // Vertical road
    final path2 = Path()
      ..moveTo(size.width * 0.45, 0)
      ..lineTo(size.width * 0.45, size.height);
    canvas.drawPath(path2, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
