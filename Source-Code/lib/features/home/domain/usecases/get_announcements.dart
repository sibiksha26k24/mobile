import '../entities/community_announcement.dart';
import '../repositories/announcement_repository.dart';

/// Use case that fetches community announcements sorted with pinned first.
class GetAnnouncements {
  const GetAnnouncements(this._repository);

  final AnnouncementRepository _repository;

  Future<List<CommunityAnnouncement>> call() async {
    final items = await _repository.getAnnouncements();
    final sorted = [...items]
      ..sort((a, b) {
        if (a.isPinned != b.isPinned) {
          return a.isPinned ? -1 : 1;
        }
        return b.publishedAt.compareTo(a.publishedAt);
      });
    return sorted;
  }
}
