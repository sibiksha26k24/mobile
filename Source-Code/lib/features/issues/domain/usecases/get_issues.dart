import '../entities/village_issue.dart';
import '../repositories/issue_repository.dart';

/// Use case to fetch village civic issues, optionally filtered by status.
class GetIssues {
  const GetIssues(this._repository);

  final IssueRepository _repository;

  Future<List<VillageIssue>> call({IssueStatus? status}) async {
    final issues = await _repository.getIssues();
    final filtered = status == null
        ? [...issues]
        : issues.where((issue) => issue.status == status).toList();
    filtered.sort((a, b) => b.reportedAt.compareTo(a.reportedAt));
    return filtered;
  }
}
