import '../../features/home/data/datasources/announcement_local_datasource.dart';
import '../../features/home/data/repositories/announcement_repository_impl.dart';
import '../../features/home/domain/usecases/get_announcements.dart';
import '../../features/home/presentation/controllers/home_controller.dart';
import '../../features/issues/data/datasources/issue_local_datasource.dart';
import '../../features/issues/data/repositories/issue_repository_impl.dart';
import '../../features/issues/domain/usecases/get_issues.dart';
import '../../features/issues/domain/usecases/submit_issue.dart';
import '../../features/issues/presentation/controllers/issues_controller.dart';
import '../../features/marketplace/data/datasources/marketplace_local_datasource.dart';
import '../../features/marketplace/data/repositories/marketplace_repository_impl.dart';
import '../../features/marketplace/domain/usecases/get_local_products.dart';
import '../../features/marketplace/presentation/controllers/marketplace_controller.dart';
import '../../features/services/data/datasources/service_local_datasource.dart';
import '../../features/services/data/repositories/service_repository_impl.dart';
import '../../features/services/domain/usecases/get_village_services.dart';
import '../../features/services/presentation/controllers/services_controller.dart';
import '../auth/session_controller.dart';
import '../auth/user_role.dart';
import '../firebase/fcm_notification_service.dart';
import '../firebase/firebase_auth_service.dart';
import '../firebase/firebase_service.dart';
import '../firebase/firebase_storage_service.dart';
import '../firebase/firestore_service.dart';

/// Lightweight composition root wiring session state, Firebase services,
/// repositories, use cases, and controllers.
class AppDependencies {
  AppDependencies({
    required this.sessionController,
    required this.firebaseService,
    required this.authService,
    required this.firestoreService,
    required this.storageService,
    required this.notificationService,
    required this.homeController,
    required this.marketplaceController,
    required this.servicesController,
    required this.issuesController,
  });

  factory AppDependencies.create({
    FirebaseService? firebaseService,
    UserRole initialRole = UserRole.user,
  }) {
    final session = SessionController(initialRole: initialRole);
    final firebase = firebaseService ?? FirebaseService.instance;

    // Firebase services (gracefully stay inactive until real config is supplied)
    final authService = FirebaseAuthService(firebase);
    final firestoreService = FirestoreService(firebase);
    final storageService = FirebaseStorageService(firebase);
    final notificationService = FcmNotificationService(firebase);

    // Local seed data sources (active offline fallback)
    final announcementDataSource = AnnouncementLocalDataSource();
    final marketplaceDataSource = MarketplaceLocalDataSource();
    final serviceDataSource = ServiceLocalDataSource();
    final issueDataSource = IssueLocalDataSource();

    // Repositories
    final announcementRepository =
        AnnouncementRepositoryImpl(announcementDataSource);
    final marketplaceRepository =
        MarketplaceRepositoryImpl(marketplaceDataSource);
    final serviceRepository = ServiceRepositoryImpl(serviceDataSource);
    final issueRepository = IssueRepositoryImpl(issueDataSource);

    // Use cases
    final getAnnouncements = GetAnnouncements(announcementRepository);
    final getLocalProducts = GetLocalProducts(marketplaceRepository);
    final getVillageServices = GetVillageServices(serviceRepository);
    final getIssues = GetIssues(issueRepository);
    final submitIssue = SubmitIssue(issueRepository);

    return AppDependencies(
      sessionController: session,
      firebaseService: firebase,
      authService: authService,
      firestoreService: firestoreService,
      storageService: storageService,
      notificationService: notificationService,
      homeController: HomeController(getAnnouncements: getAnnouncements),
      marketplaceController:
          MarketplaceController(getLocalProducts: getLocalProducts),
      servicesController:
          ServicesController(getVillageServices: getVillageServices),
      issuesController: IssuesController(
        getIssues: getIssues,
        submitIssue: submitIssue,
        issueRepository: issueRepository,
      ),
    );
  }

  final SessionController sessionController;
  final FirebaseService firebaseService;
  final FirebaseAuthService authService;
  final FirestoreService firestoreService;
  final FirebaseStorageService storageService;
  final FcmNotificationService notificationService;

  final HomeController homeController;
  final MarketplaceController marketplaceController;
  final ServicesController servicesController;
  final IssuesController issuesController;

  void dispose() {
    sessionController.dispose();
    homeController.dispose();
    marketplaceController.dispose();
    servicesController.dispose();
    issuesController.dispose();
  }
}
