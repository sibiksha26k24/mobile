import '../../domain/entities/community_announcement.dart';
import '../../domain/repositories/announcement_repository.dart';
import '../datasources/announcement_local_datasource.dart';

/// Concrete [AnnouncementRepository] backed by [AnnouncementLocalDataSource].
class AnnouncementRepositoryImpl implements AnnouncementRepository {
  const AnnouncementRepositoryImpl(this._localDataSource);

  final AnnouncementLocalDataSource _localDataSource;

  @override
  Future<List<CommunityAnnouncement>> getAnnouncements() {
    return _localDataSource.fetchAnnouncements();
  }
}
