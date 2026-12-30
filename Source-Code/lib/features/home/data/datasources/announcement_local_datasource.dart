import '../../domain/entities/community_announcement.dart';
import '../models/community_announcement_model.dart';

/// Local seed datasource for village announcements (ready to swap with REST/SQLite).
class AnnouncementLocalDataSource {
  Future<List<CommunityAnnouncementModel>> fetchAnnouncements() async {
    final now = DateTime.now();
    return [
      CommunityAnnouncementModel(
        id: 'ann-1',
        title: 'Gram Sabha Meeting This Sunday',
        body:
            'Quarterly Gram Sabha convenes at 10:00 AM at the Panchayat Hall. Agenda covers solar street lighting in Ward 4, borewell maintenance, and the upcoming harvest market schedule.',
        author: 'Panchayat Secretary',
        category: 'Governance',
        priority: AnnouncementPriority.urgent,
        publishedAt: now.subtract(const Duration(hours: 2)),
        isPinned: true,
      ),
      CommunityAnnouncementModel(
        id: 'ann-2',
        title: 'Free Soil Testing Camp at Agri Center',
        body:
            'Bring 500g dry soil samples from your plot on Tuesday or Wednesday (8:30 AM – 4:00 PM) for free NPK and pH analysis with tailored fertilizer guidance.',
        author: 'Krishi Kendra Office',
        category: 'Agriculture',
        priority: AnnouncementPriority.event,
        publishedAt: now.subtract(const Duration(hours: 9)),
        isPinned: true,
      ),
      CommunityAnnouncementModel(
        id: 'ann-3',
        title: 'Drinking Water Supply Schedule Update',
        body:
            'Wards 1, 2, and 3 will receive morning supply from 6:00 AM to 8:30 AM. Wards 4, 5, and 6 will receive evening supply from 4:30 PM to 7:00 PM during pipeline flushing.',
        author: 'Water Works Team',
        category: 'Utilities',
        priority: AnnouncementPriority.normal,
        publishedAt: now.subtract(const Duration(days: 1, hours: 3)),
      ),
      CommunityAnnouncementModel(
        id: 'ann-4',
        title: 'Mobile Health Clinic Visit — Ward 5',
        body:
            'General checkups, blood pressure screening, and maternal care consultations will be available near the Primary School veranda this Friday from 9:00 AM to 2:00 PM.',
        author: 'Primary Health Centre',
        category: 'Health',
        priority: AnnouncementPriority.event,
        publishedAt: now.subtract(const Duration(days: 2)),
      ),
    ];
  }
}
