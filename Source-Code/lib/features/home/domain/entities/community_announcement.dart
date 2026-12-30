/// Priority level for community announcements.
enum AnnouncementPriority { urgent, normal, event }

/// Domain entity representing a village announcement or notice.
class CommunityAnnouncement {
  const CommunityAnnouncement({
    required this.id,
    required this.title,
    required this.body,
    required this.author,
    required this.category,
    required this.priority,
    required this.publishedAt,
    this.isPinned = false,
  });

  final String id;
  final String title;
  final String body;
  final String author;
  final String category;
  final AnnouncementPriority priority;
  final DateTime publishedAt;
  final bool isPinned;
}
