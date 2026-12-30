import '../../../../core/errors/failure.dart';
import '../entities/village_issue.dart';
import '../repositories/issue_repository.dart';

/// Use case that validates and submits a new village civic issue.
class SubmitIssue {
  const SubmitIssue(this._repository);

  final IssueRepository _repository;

  Future<VillageIssue> call({
    required String title,
    required String description,
    required IssueCategory category,
    required String ward,
    required String reporterName,
  }) async {
    final cleanTitle = title.trim();
    final cleanDescription = description.trim();
    final cleanReporter = reporterName.trim();

    if (cleanTitle.length < 5) {
      throw const ValidationFailure('Please enter a title of at least 5 characters.');
    }
    if (cleanDescription.length < 12) {
      throw const ValidationFailure('Please describe the issue in at least 12 characters.');
    }
    if (cleanReporter.isEmpty) {
      throw const ValidationFailure('Please provide your name.');
    }

    return _repository.submitIssue(
      title: cleanTitle,
      description: cleanDescription,
      category: category,
      ward: ward.trim().isEmpty ? 'Ward 1' : ward.trim(),
      reporterName: cleanReporter,
    );
  }
}
