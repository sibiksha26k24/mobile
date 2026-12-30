/// Civic issue categories reported by villagers.
enum IssueCategory {
  water('Water'),
  roads('Roads'),
  electricity('Electricity'),
  sanitation('Sanitation'),
  other('Other');

  const IssueCategory(this.label);
  final String label;
}

/// Lifecycle status of a civic issue report.
enum IssueStatus {
  open('Open'),
  inProgress('In Progress'),
  resolved('Resolved');

  const IssueStatus(this.label);
  final String label;
}

/// Domain entity representing a villager-submitted civic issue.
class VillageIssue {
  const VillageIssue({
    required this.id,
    required this.title,
    required this.description,
    required this.category,
    required this.ward,
    required this.reporterName,
    required this.reportedAt,
    required this.status,
    this.upvotes = 0,
  });

  final String id;
  final String title;
  final String description;
  final IssueCategory category;
  final String ward;
  final String reporterName;
  final DateTime reportedAt;
  final IssueStatus status;
  final int upvotes;

  VillageIssue copyWith({
    IssueStatus? status,
    int? upvotes,
  }) {
    return VillageIssue(
      id: id,
      title: title,
      description: description,
      category: category,
      ward: ward,
      reporterName: reporterName,
      reportedAt: reportedAt,
      status: status ?? this.status,
      upvotes: upvotes ?? this.upvotes,
    );
  }
}
