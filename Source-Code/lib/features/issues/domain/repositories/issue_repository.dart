import '../entities/village_issue.dart';

/// Repository contract for civic issue reporting and tracking.
abstract interface class IssueRepository {
  Future<List<VillageIssue>> getIssues();
  Future<VillageIssue> submitIssue({
    required String title,
    required String description,
    required IssueCategory category,
    required String ward,
    required String reporterName,
  });
  Future<VillageIssue> upvoteIssue(String issueId);
  Future<VillageIssue> updateIssueStatus(String issueId, IssueStatus status);
}
