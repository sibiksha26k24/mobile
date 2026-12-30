import 'package:flutter/foundation.dart';

import '../../../../core/errors/failure.dart';
import '../../domain/entities/village_issue.dart';
import '../../domain/repositories/issue_repository.dart';
import '../../domain/usecases/get_issues.dart';
import '../../domain/usecases/submit_issue.dart';

/// State controller for the Civic Issues reporting and tracking feature.
class IssuesController extends ChangeNotifier {
  IssuesController({
    required GetIssues getIssues,
    required SubmitIssue submitIssue,
    required IssueRepository issueRepository,
  })  : _getIssues = getIssues,
        _submitIssue = submitIssue,
        _issueRepository = issueRepository;

  final GetIssues _getIssues;
  final SubmitIssue _submitIssue;
  final IssueRepository _issueRepository;

  List<VillageIssue> _allIssues = const [];
  IssueStatus? _selectedStatus;
  bool _isLoading = false;
  bool _isSubmitting = false;
  String? _errorMessage;

  List<VillageIssue> get allIssues => _allIssues;
  List<VillageIssue> get issues {
    if (_selectedStatus == null) return _allIssues;
    return _allIssues.where((i) => i.status == _selectedStatus).toList();
  }

  int get openIssueCount =>
      _allIssues.where((i) => i.status == IssueStatus.open).length;

  int get resolvedIssueCount =>
      _allIssues.where((i) => i.status == IssueStatus.resolved).length;

  int get inProgressIssueCount =>
      _allIssues.where((i) => i.status == IssueStatus.inProgress).length;

  IssueStatus? get selectedStatus => _selectedStatus;
  bool get isLoading => _isLoading;
  bool get isSubmitting => _isSubmitting;
  String? get errorMessage => _errorMessage;

  Future<void> load() async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      _allIssues = await _getIssues();
    } catch (_) {
      _errorMessage = 'Could not load civic reports.';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  void filterByStatus(IssueStatus? status) {
    if (_selectedStatus == status) return;
    _selectedStatus = status;
    notifyListeners();
  }

  Future<String?> reportIssue({
    required String title,
    required String description,
    required IssueCategory category,
    required String ward,
    required String reporterName,
  }) async {
    _isSubmitting = true;
    notifyListeners();

    try {
      await _submitIssue(
        title: title,
        description: description,
        category: category,
        ward: ward,
        reporterName: reporterName,
      );
      _allIssues = await _getIssues();
      _selectedStatus = null;
      return null;
    } on Failure catch (failure) {
      return failure.message;
    } catch (_) {
      return 'Unable to submit your report. Please try again.';
    } finally {
      _isSubmitting = false;
      notifyListeners();
    }
  }

  Future<void> upvote(String issueId) async {
    try {
      await _issueRepository.upvoteIssue(issueId);
      _allIssues = await _getIssues();
      notifyListeners();
    } catch (_) {
      // Non-critical action; leave current state intact.
    }
  }

  Future<void> updateStatus(String issueId, IssueStatus nextStatus) async {
    try {
      await _issueRepository.updateIssueStatus(issueId, nextStatus);
      _allIssues = await _getIssues();
      notifyListeners();
    } catch (_) {
      // Leave current state intact on transient error.
    }
  }
}
