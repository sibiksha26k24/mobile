import 'package:flutter_test/flutter_test.dart';
import 'package:villagezone/core/errors/failure.dart';
import 'package:villagezone/features/home/data/datasources/announcement_local_datasource.dart';
import 'package:villagezone/features/home/data/repositories/announcement_repository_impl.dart';
import 'package:villagezone/features/home/domain/usecases/get_announcements.dart';
import 'package:villagezone/features/issues/data/datasources/issue_local_datasource.dart';
import 'package:villagezone/features/issues/data/repositories/issue_repository_impl.dart';
import 'package:villagezone/features/issues/domain/entities/village_issue.dart';
import 'package:villagezone/features/issues/domain/usecases/submit_issue.dart';
import 'package:villagezone/features/marketplace/data/datasources/marketplace_local_datasource.dart';
import 'package:villagezone/features/marketplace/data/repositories/marketplace_repository_impl.dart';
import 'package:villagezone/features/marketplace/domain/entities/local_product.dart';
import 'package:villagezone/features/marketplace/domain/usecases/get_local_products.dart';
import 'package:villagezone/features/services/data/datasources/service_local_datasource.dart';
import 'package:villagezone/features/services/data/repositories/service_repository_impl.dart';
import 'package:villagezone/features/services/domain/usecases/get_village_services.dart';

void main() {
  test('GetAnnouncements places pinned announcements first', () async {
    final useCase = GetAnnouncements(
      AnnouncementRepositoryImpl(AnnouncementLocalDataSource()),
    );
    final result = await useCase();

    expect(result, isNotEmpty);
    expect(result.first.isPinned, isTrue);
    final firstUnpinnedIndex = result.indexWhere((a) => !a.isPinned);
    if (firstUnpinnedIndex != -1) {
      expect(
        result.skip(firstUnpinnedIndex).every((a) => !a.isPinned),
        isTrue,
      );
    }
  });

  test('GetLocalProducts filters by category and search query', () async {
    final useCase = GetLocalProducts(
      MarketplaceRepositoryImpl(MarketplaceLocalDataSource()),
    );

    final dairy = await useCase(category: ProductCategory.dairy);
    expect(dairy, isNotEmpty);
    expect(dairy.every((p) => p.category == ProductCategory.dairy), isTrue);

    final search = await useCase(query: 'tomato');
    expect(search.length, 1);
    expect(search.first.name, contains('Tomatoes'));
  });

  test('GetVillageServices prioritizes emergency contacts first', () async {
    final useCase = GetVillageServices(
      ServiceRepositoryImpl(ServiceLocalDataSource()),
    );
    final services = await useCase();

    expect(services, isNotEmpty);
    expect(services.first.isEmergency, isTrue);
  });

  test('SubmitIssue validates inputs and stores valid reports', () async {
    final repository = IssueRepositoryImpl(IssueLocalDataSource());
    final useCase = SubmitIssue(repository);

    expect(
      () => useCase(
        title: 'Hi',
        description: 'Short',
        category: IssueCategory.water,
        ward: 'Ward 1',
        reporterName: 'Asha',
      ),
      throwsA(isA<ValidationFailure>()),
    );

    final created = await useCase(
      title: 'Broken handpump near park',
      description: 'The handle snapped yesterday evening and leaks water.',
      category: IssueCategory.water,
      ward: 'Ward 5',
      reporterName: 'Asha M.',
    );

    expect(created.status, IssueStatus.open);
    expect(created.ward, 'Ward 5');
    final all = await repository.getIssues();
    expect(all.first.id, created.id);
  });
}
