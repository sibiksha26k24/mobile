import '../../domain/entities/village_issue.dart';

/// Data model with JSON helpers for [VillageIssue].
class VillageIssueModel extends VillageIssue {
  const VillageIssueModel({
    required super.id,
    required super.title,
    required super.description,
    required super.category,
    required super.ward,
    required super.reporterName,
    required super.reportedAt,
    required super.status,
    super.upvotes,
  });

  factory VillageIssueModel.fromJson(Map<String, dynamic> json) {
    return VillageIssueModel(
      id: json['id'] as String,
      title: json['title'] as String,
      description: json['description'] as String,
      category: IssueCategory.values.byName(json['category'] as String),
      ward: json['ward'] as String,
      reporterName: json['reporterName'] as String,
      reportedAt: DateTime.parse(json['reportedAt'] as String),
      status: IssueStatus.values.byName(json['status'] as String),
      upvotes: json['upvotes'] as int? ?? 0,
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'title': title,
        'description': description,
        'category': category.name,
        'ward': ward,
        'reporterName': reporterName,
        'reportedAt': reportedAt.toIso8601String(),
        'status': status.name,
        'upvotes': upvotes,
      };
}
