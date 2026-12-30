import '../../domain/entities/village_issue.dart';
import '../../domain/repositories/issue_repository.dart';
import '../datasources/issue_local_datasource.dart';

/// Concrete [IssueRepository] backed by [IssueLocalDataSource].
class IssueRepositoryImpl implements IssueRepository {
  const IssueRepositoryImpl(this._localDataSource);

  final IssueLocalDataSource _localDataSource;

  @override
  Future<List<VillageIssue>> getIssues() {
    return _localDataSource.fetchIssues();
  }

  @override
  Future<VillageIssue> submitIssue({
    required String title,
    required String description,
    required IssueCategory category,
    required String ward,
    required String reporterName,
  }) {
    return _localDataSource.addIssue(
      title: title,
      description: description,
      category: category,
      ward: ward,
      reporterName: reporterName,
    );
  }

  @override
  Future<VillageIssue> upvoteIssue(String issueId) {
    return _localDataSource.incrementUpvote(issueId);
  }

  @override
  Future<VillageIssue> updateIssueStatus(String issueId, IssueStatus status) {
    return _localDataSource.updateStatus(issueId, status);
  }
}
