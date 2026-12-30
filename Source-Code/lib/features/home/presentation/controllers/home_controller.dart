import 'package:flutter/foundation.dart';

import '../../domain/entities/community_announcement.dart';
import '../../domain/usecases/get_announcements.dart';

/// State controller for the Home / Village Hub feature.
class HomeController extends ChangeNotifier {
  HomeController({required GetAnnouncements getAnnouncements})
      : _getAnnouncements = getAnnouncements;

  final GetAnnouncements _getAnnouncements;

  List<CommunityAnnouncement> _announcements = const [];
  AnnouncementPriority? _selectedPriority;
  bool _isLoading = false;
  String? _errorMessage;

  List<CommunityAnnouncement> get announcements {
    if (_selectedPriority == null) return _announcements;
    return _announcements
        .where((item) => item.priority == _selectedPriority)
        .toList();
  }

  List<CommunityAnnouncement> get allAnnouncements => _announcements;
  AnnouncementPriority? get selectedPriority => _selectedPriority;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  Future<void> load() async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      _announcements = await _getAnnouncements();
    } catch (error) {
      _errorMessage = 'Could not load announcements. Please try again.';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  void filterByPriority(AnnouncementPriority? priority) {
    if (_selectedPriority == priority) return;
    _selectedPriority = priority;
    notifyListeners();
  }
}
