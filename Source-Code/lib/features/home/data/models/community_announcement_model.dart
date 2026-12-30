import '../../domain/entities/community_announcement.dart';

/// Data model with serialization helpers for [CommunityAnnouncement].
class CommunityAnnouncementModel extends CommunityAnnouncement {
  const CommunityAnnouncementModel({
    required super.id,
    required super.title,
    required super.body,
    required super.author,
    required super.category,
    required super.priority,
    required super.publishedAt,
    super.isPinned,
  });

  factory CommunityAnnouncementModel.fromJson(Map<String, dynamic> json) {
    return CommunityAnnouncementModel(
      id: json['id'] as String,
      title: json['title'] as String,
      body: json['body'] as String,
      author: json['author'] as String,
      category: json['category'] as String,
      priority: AnnouncementPriority.values.byName(json['priority'] as String),
      publishedAt: DateTime.parse(json['publishedAt'] as String),
      isPinned: json['isPinned'] as bool? ?? false,
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'title': title,
        'body': body,
        'author': author,
        'category': category,
        'priority': priority.name,
        'publishedAt': publishedAt.toIso8601String(),
        'isPinned': isPinned,
      };
}
