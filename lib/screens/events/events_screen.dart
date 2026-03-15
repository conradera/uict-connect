import 'package:flutter/material.dart';
import 'package:uict_connect/utils/app_theme.dart';

class EventsScreen extends StatefulWidget {
  const EventsScreen({super.key});

  @override
  State<EventsScreen> createState() => _EventsScreenState();
}

class _EventsScreenState extends State<EventsScreen> {
  final Set<int> _rsvpSet = {};

  final List<_EventItem> _upcomingEvents = [
    _EventItem(
      title: 'UICT Hackathon 2026',
      date: DateTime(2026, 3, 22),
      location: 'Main Hall',
      time: '8:00 AM - 8:00 PM',
      organizer: 'Tech Club',
      attendees: 156,
    ),
    _EventItem(
      title: 'Annual Cultural Gala Night',
      date: DateTime(2026, 3, 29),
      location: 'Sports Ground',
      time: '5:00 PM - 11:00 PM',
      organizer: 'Students Union',
      attendees: 423,
    ),
    _EventItem(
      title: 'Career Fair 2026',
      date: DateTime(2026, 4, 5),
      location: 'Block A',
      time: '9:00 AM - 4:00 PM',
      organizer: 'Career Services',
      attendees: 289,
    ),
    _EventItem(
      title: 'Inter-University Coding Competition',
      date: DateTime(2026, 4, 12),
      location: 'Computer Lab',
      time: '10:00 AM - 5:00 PM',
      organizer: 'CS Dept',
      attendees: 78,
    ),
    _EventItem(
      title: 'Alumni Networking Dinner',
      date: DateTime(2026, 4, 19),
      location: 'Conference Hall',
      time: '6:00 PM - 9:00 PM',
      organizer: 'Alumni Association',
      attendees: 95,
    ),
  ];

  final List<_EventItem> _pastEvents = [
    _EventItem(
      title: 'Orientation Week',
      date: DateTime(2026, 1, 12),
      location: 'Main Hall',
      time: '9:00 AM - 3:00 PM',
      organizer: 'Academic Registrar',
      attendees: 512,
    ),
    _EventItem(
      title: 'Open Source Workshop',
      date: DateTime(2026, 2, 8),
      location: 'Block C Lab',
      time: '2:00 PM - 5:00 PM',
      organizer: 'Tech Club',
      attendees: 64,
    ),
  ];

  static const List<String> _monthAbbrev = [
    'JAN', 'FEB', 'MAR', 'APR', 'MAY', 'JUN',
    'JUL', 'AUG', 'SEP', 'OCT', 'NOV', 'DEC',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Events'),
        actions: [
          IconButton(
            icon: const Icon(Icons.calendar_month),
            onPressed: () {},
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.only(bottom: 80),
        children: [
          _buildSectionHeader('Upcoming Events', AppColors.primaryBlue),
          ..._upcomingEvents.asMap().entries.map((entry) {
            return _buildEventCard(entry.value, entry.key, isPast: false);
          }),
          const SizedBox(height: 16),
          _buildSectionHeader('Past Events', AppColors.textSecondary),
          ..._pastEvents.asMap().entries.map((entry) {
            return _buildEventCard(
              entry.value,
              entry.key + _upcomingEvents.length,
              isPast: true,
            );
          }),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Create Event coming soon!')),
          );
        },
        child: const Icon(Icons.add),
      ),
    );
  }

  Widget _buildSectionHeader(String title, Color color) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
      child: Text(
        title,
        style: TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.w800,
          color: color,
        ),
      ),
    );
  }

  Widget _buildEventCard(_EventItem event, int index, {required bool isPast}) {
    final isRsvp = _rsvpSet.contains(index);
    final opacity = isPast ? 0.5 : 1.0;

    return Opacity(
      opacity: opacity,
      child: Card(
        margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
        elevation: isPast ? 0 : 1,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Date badge
              Container(
                width: 56,
                padding: const EdgeInsets.symmetric(vertical: 10),
                decoration: BoxDecoration(
                  color: isPast
                      ? AppColors.surface
                      : AppColors.primaryBlue.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Column(
                  children: [
                    Text(
                      '${event.date.day}',
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.w800,
                        color:
                            isPast ? AppColors.textSecondary : AppColors.primaryBlue,
                      ),
                    ),
                    Text(
                      _monthAbbrev[event.date.month - 1],
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                        color:
                            isPast ? AppColors.textSecondary : AppColors.primaryBlue,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 14),
              // Details
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      event.title,
                      style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                        color: AppColors.textPrimary,
                      ),
                    ),
                    const SizedBox(height: 6),
                    _buildInfoRow(Icons.location_on_outlined, event.location),
                    const SizedBox(height: 3),
                    _buildInfoRow(Icons.access_time, event.time),
                    const SizedBox(height: 3),
                    _buildInfoRow(Icons.group_outlined, event.organizer),
                    const SizedBox(height: 10),
                    Row(
                      children: [
                        // Attendee avatar stack
                        SizedBox(
                          width: 60,
                          height: 24,
                          child: Stack(
                            children: List.generate(3, (i) {
                              return Positioned(
                                left: i * 16.0,
                                child: CircleAvatar(
                                  radius: 12,
                                  backgroundColor: [
                                    AppColors.skyBlue,
                                    AppColors.accentGreen,
                                    AppColors.gold,
                                  ][i],
                                  child: Text(
                                    ['A', 'B', 'C'][i],
                                    style: const TextStyle(
                                      fontSize: 10,
                                      color: Colors.white,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                ),
                              );
                            }),
                          ),
                        ),
                        Text(
                          '${event.attendees} attending',
                          style: const TextStyle(
                            fontSize: 12,
                            color: AppColors.textSecondary,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        const Spacer(),
                        if (!isPast)
                          SizedBox(
                            height: 32,
                            child: isRsvp
                                ? ElevatedButton.icon(
                                    onPressed: () {
                                      setState(() => _rsvpSet.remove(index));
                                    },
                                    icon: const Icon(Icons.check, size: 16),
                                    label: const Text('Going'),
                                    style: ElevatedButton.styleFrom(
                                      minimumSize: Size.zero,
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 12),
                                      textStyle: const TextStyle(
                                        fontSize: 12,
                                        fontWeight: FontWeight.w600,
                                      ),
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(8),
                                      ),
                                    ),
                                  )
                                : OutlinedButton(
                                    onPressed: () {
                                      setState(() => _rsvpSet.add(index));
                                    },
                                    style: OutlinedButton.styleFrom(
                                      minimumSize: Size.zero,
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 12),
                                      side: const BorderSide(
                                          color: AppColors.primaryBlue),
                                      foregroundColor: AppColors.primaryBlue,
                                      textStyle: const TextStyle(
                                        fontSize: 12,
                                        fontWeight: FontWeight.w600,
                                      ),
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(8),
                                      ),
                                    ),
                                    child: const Text('RSVP'),
                                  ),
                          ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildInfoRow(IconData icon, String text) {
    return Row(
      children: [
        Icon(icon, size: 14, color: AppColors.textSecondary),
        const SizedBox(width: 4),
        Expanded(
          child: Text(
            text,
            style: const TextStyle(
              fontSize: 12,
              color: AppColors.textSecondary,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    );
  }
}

class _EventItem {
  final String title;
  final DateTime date;
  final String location;
  final String time;
  final String organizer;
  final int attendees;

  const _EventItem({
    required this.title,
    required this.date,
    required this.location,
    required this.time,
    required this.organizer,
    required this.attendees,
  });
}
