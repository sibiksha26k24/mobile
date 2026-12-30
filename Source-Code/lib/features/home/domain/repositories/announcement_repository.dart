import '../entities/community_announcement.dart';

/// Repository contract for village announcements.
abstract interface class AnnouncementRepository {
  Future<List<CommunityAnnouncement>> getAnnouncements();
}
