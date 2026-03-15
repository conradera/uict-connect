class PostModel {
  final String id;
  final String authorName;
  final String authorUsername;
  final String authorAvatar;
  final String content;
  final String? imageUrl;
  final DateTime createdAt;
  final int comments;
  final int reposts;
  final int likes;
  final int views;
  final bool isLiked;
  final bool isReposted;
  final bool isBookmarked;
  final bool isVerified;

  PostModel({
    required this.id,
    required this.authorName,
    required this.authorUsername,
    required this.authorAvatar,
    required this.content,
    this.imageUrl,
    required this.createdAt,
    this.comments = 0,
    this.reposts = 0,
    this.likes = 0,
    this.views = 0,
    this.isLiked = false,
    this.isReposted = false,
    this.isBookmarked = false,
    this.isVerified = false,
  });

  String get timeAgo {
    final now = DateTime.now();
    final diff = now.difference(createdAt);
    if (diff.inDays > 0) return '${diff.inDays}d';
    if (diff.inHours > 0) return '${diff.inHours}h';
    if (diff.inMinutes > 0) return '${diff.inMinutes}m';
    return 'now';
  }
}

// Sample data for the campus social media
final List<PostModel> samplePosts = [
  PostModel(
    id: '1',
    authorName: 'UICT Official',
    authorUsername: '@UICT_Official',
    authorAvatar: 'https://i.pravatar.cc/150?img=1',
    content:
        'Registration for Semester II 2026 is now open! All students are advised to complete their registration before March 28th. Visit the Academic Registrar\'s office for assistance. #UITConnect #Registration',
    createdAt: DateTime.now().subtract(const Duration(hours: 2)),
    comments: 45,
    reposts: 128,
    likes: 892,
    views: 15400,
    isVerified: true,
  ),
  PostModel(
    id: '2',
    authorName: 'Sarah Namukasa',
    authorUsername: '@sarah_dev',
    authorAvatar: 'https://i.pravatar.cc/150?img=5',
    content:
        'Just finished my final year project presentation on AI-powered crop disease detection! Thanks to my supervisor Dr. Okello for the guidance. The future of agri-tech in Uganda is bright! 🌱',
    imageUrl: 'https://picsum.photos/600/400?random=1',
    createdAt: DateTime.now().subtract(const Duration(hours: 5)),
    comments: 23,
    reposts: 45,
    likes: 312,
    views: 4500,
    isLiked: true,
  ),
  PostModel(
    id: '3',
    authorName: 'Tech Club UICT',
    authorUsername: '@TechClubUICT',
    authorAvatar: 'https://i.pravatar.cc/150?img=8',
    content:
        'Hackathon alert! 🚀 Join us this Saturday for the annual UICT Hackathon. Theme: "Digital Solutions for Community Development." Prizes worth 5M UGX! Register at the CS department.',
    imageUrl: 'https://picsum.photos/600/400?random=2',
    createdAt: DateTime.now().subtract(const Duration(hours: 8)),
    comments: 67,
    reposts: 234,
    likes: 567,
    views: 8900,
    isVerified: true,
  ),
  PostModel(
    id: '4',
    authorName: 'David Mugisha',
    authorUsername: '@david_m',
    authorAvatar: 'https://i.pravatar.cc/150?img=12',
    content:
        'The new computer lab in Block C is incredible! Finally, enough machines for everyone. Big thanks to the administration. #UITCampusLife',
    createdAt: DateTime.now().subtract(const Duration(hours: 12)),
    comments: 15,
    reposts: 22,
    likes: 189,
    views: 2300,
  ),
  PostModel(
    id: '5',
    authorName: 'Library UICT',
    authorUsername: '@UITLibrary',
    authorAvatar: 'https://i.pravatar.cc/150?img=15',
    content:
        'Extended hours during exam season! The library will remain open until 10 PM from March 15th - April 5th. Study rooms can be booked through the new online system. Good luck with your exams! 📚',
    createdAt: DateTime.now().subtract(const Duration(days: 1)),
    comments: 32,
    reposts: 89,
    likes: 445,
    views: 6700,
    isVerified: true,
    isBookmarked: true,
  ),
  PostModel(
    id: '6',
    authorName: 'Grace Achieng',
    authorUsername: '@grace_code',
    authorAvatar: 'https://i.pravatar.cc/150?img=20',
    content:
        'Who else is excited about the upcoming inter-university coding competition? UICT vs Makerere vs Kyambogo! Let\'s show them what we\'ve got! 💪 #CodeWars2026',
    createdAt: DateTime.now().subtract(const Duration(days: 1, hours: 3)),
    comments: 78,
    reposts: 156,
    likes: 723,
    views: 11200,
    isReposted: true,
  ),
  PostModel(
    id: '7',
    authorName: 'Sports UICT',
    authorUsername: '@UITSports',
    authorAvatar: 'https://i.pravatar.cc/150?img=25',
    content:
        'Congratulations to the UICT football team for winning the regional tournament! 🏆 Final score: UICT 3 - 1 Busitema. What a performance by captain James Otim!',
    imageUrl: 'https://picsum.photos/600/400?random=3',
    createdAt: DateTime.now().subtract(const Duration(days: 2)),
    comments: 95,
    reposts: 312,
    likes: 1245,
    views: 18900,
    isVerified: true,
    isLiked: true,
  ),
];
