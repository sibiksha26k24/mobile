import '../../domain/entities/village_issue.dart';
import '../models/village_issue_model.dart';

/// In-memory local datasource seeded with realistic civic reports.
class IssueLocalDataSource {
  IssueLocalDataSource() {
    final now = DateTime.now();
    _issues.addAll([
      VillageIssueModel(
        id: 'iss-1',
        title: 'Streetlight out near bus stop',
        description:
            'The pole light directly opposite the east bus shelter has not turned on for three nights, making evening boarding unsafe.',
        category: IssueCategory.electricity,
        ward: 'Ward 3',
        reporterName: 'Prakash R.',
        reportedAt: now.subtract(const Duration(hours: 5)),
        status: IssueStatus.open,
        upvotes: 14,
      ),
      VillageIssueModel(
        id: 'iss-2',
        title: 'Pothole patching by canal bridge',
        description:
            'Deep rut on the western approach of the canal bridge slows tractors and two-wheelers after last week’s rain.',
        category: IssueCategory.roads,
        ward: 'Ward 4',
        reporterName: 'Anita Sharma',
        reportedAt: now.subtract(const Duration(days: 1, hours: 6)),
        status: IssueStatus.inProgress,
        upvotes: 23,
      ),
      VillageIssueModel(
        id: 'iss-3',
        title: 'Low water pressure in upper lane',
        description:
            'Houses along the northern slope have had weak morning flow since Tuesday. Valve inspection requested.',
        category: IssueCategory.water,
        ward: 'Ward 6',
        reporterName: 'Devika S.',
        reportedAt: now.subtract(const Duration(days: 2, hours: 2)),
        status: IssueStatus.open,
        upvotes: 9,
      ),
      VillageIssueModel(
        id: 'iss-4',
        title: 'Market yard drain cleared',
        description:
            'Blocked stormwater drain behind the vegetable stalls has been desilted and covered with fresh concrete slabs.',
        category: IssueCategory.sanitation,
        ward: 'Ward 2',
        reporterName: 'Harish G.',
        reportedAt: now.subtract(const Duration(days: 4)),
        status: IssueStatus.resolved,
        upvotes: 31,
      ),
    ]);
  }

  final List<VillageIssueModel> _issues = [];
  int _counter = 5;

  Future<List<VillageIssueModel>> fetchIssues() async {
    return List<VillageIssueModel>.unmodifiable(_issues);
  }

  Future<VillageIssueModel> addIssue({
    required String title,
    required String description,
    required IssueCategory category,
    required String ward,
    required String reporterName,
  }) async {
    final model = VillageIssueModel(
      id: 'iss-${_counter++}',
      title: title,
      description: description,
      category: category,
      ward: ward,
      reporterName: reporterName,
      reportedAt: DateTime.now(),
      status: IssueStatus.open,
      upvotes: 1,
    );
    _issues.insert(0, model);
    return model;
  }

  Future<VillageIssueModel> incrementUpvote(String issueId) async {
    final index = _issues.indexWhere((element) => element.id == issueId);
    if (index == -1) {
      throw StateError('Issue $issueId not found.');
    }
    final existing = _issues[index];
    final updated = VillageIssueModel(
      id: existing.id,
      title: existing.title,
      description: existing.description,
      category: existing.category,
      ward: existing.ward,
      reporterName: existing.reporterName,
      reportedAt: existing.reportedAt,
      status: existing.status,
      upvotes: existing.upvotes + 1,
    );
    _issues[index] = updated;
    return updated;
  }

  Future<VillageIssueModel> updateStatus(
    String issueId,
    IssueStatus status,
  ) async {
    final index = _issues.indexWhere((element) => element.id == issueId);
    if (index == -1) {
      throw StateError('Issue $issueId not found.');
    }
    final existing = _issues[index];
    final updated = VillageIssueModel(
      id: existing.id,
      title: existing.title,
      description: existing.description,
      category: existing.category,
      ward: existing.ward,
      reporterName: existing.reporterName,
      reportedAt: existing.reportedAt,
      status: status,
      upvotes: existing.upvotes,
    );
    _issues[index] = updated;
    return updated;
  }
}
