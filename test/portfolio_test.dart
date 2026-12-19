import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:portfolio/data/repositories/portfolio_repository.dart';
import 'package:portfolio/data/services/external_link_service.dart';
import 'package:portfolio/domain/models/portfolio_models.dart';
import 'package:portfolio/main.dart';
import 'package:portfolio/ui/features/portfolio/view_models/portfolio_view_model.dart';

class _FakeExternalLinkService extends ExternalLinkService {
  final List<String> openedUrls = [];
  final List<String> copiedTexts = [];

  @override
  Future<bool> openUrl(String rawUrl) async {
    openedUrls.add(rawUrl);
    return true;
  }

  @override
  Future<void> copyText(String text) async {
    copiedTexts.add(text);
  }
}

void main() {
  test('PortfolioViewModel filters projects by category', () {
    final vm = PortfolioViewModel(
      repository: const PortfolioRepository(),
      linkService: _FakeExternalLinkService(),
    );
    addTearDown(vm.dispose);

    expect(vm.filteredProjects.length, 3);

    vm.selectCategory(ProjectCategory.aiMl);
    expect(
      vm.filteredProjects.map((p) => p.id),
      equals(['stockboarding', 'changerisk']),
    );

    vm.selectCategory(ProjectCategory.mobile);
    expect(
      vm.filteredProjects.map((p) => p.id),
      equals(['studentstay', 'stockboarding']),
    );

    vm.selectCategory(ProjectCategory.all);
    expect(vm.filteredProjects.length, 3);
  });

  testWidgets('Desktop portfolio renders all sections and filters projects', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(1440, 1200);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    final fakeLinks = _FakeExternalLinkService();
    final vm = PortfolioViewModel(
      repository: const PortfolioRepository(),
      linkService: fakeLinks,
    );
    addTearDown(vm.dispose);

    await tester.pumpWidget(PortfolioApp(viewModel: vm));
    await tester.pump(const Duration(milliseconds: 100));

    expect(find.text('Aditya Pandey'), findsOneWidget);
    expect(find.text('StudentStay'), findsOneWidget);
    expect(find.text('StockBoarding'), findsOneWidget);
    expect(find.text('ChangeRisk Predictor'), findsOneWidget);
    expect(find.text('SDE Intern'), findsOneWidget);

    await Scrollable.ensureVisible(
      tester.element(find.text('AI / ML')),
      alignment: 0.45,
    );
    await tester.pump();
    await tester.tap(find.text('AI / ML'));
    await tester.pump();

    expect(find.text('StudentStay'), findsNothing);
    expect(find.text('StockBoarding'), findsOneWidget);
    expect(find.text('ChangeRisk Predictor'), findsOneWidget);

    await Scrollable.ensureVisible(
      tester.element(find.text('StockBoarding')),
      alignment: 0.45,
    );
    await tester.pump();
    await tester.tap(find.text('StockBoarding'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 400));

    expect(find.text('KEY ENGINEERING HIGHLIGHTS'), findsOneWidget);
    await tester.tap(find.text('Close'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 400));
    expect(find.text('KEY ENGINEERING HIGHLIGHTS'), findsNothing);

    expect(tester.takeException(), isNull);
  });

  testWidgets('Mobile viewport renders cleanly with menu drawer action', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    final fakeLinks = _FakeExternalLinkService();
    final vm = PortfolioViewModel(
      repository: const PortfolioRepository(),
      linkService: fakeLinks,
    );
    addTearDown(vm.dispose);

    await tester.pumpWidget(PortfolioApp(viewModel: vm));
    await tester.pump(const Duration(milliseconds: 100));

    final menuFinder = find.byIcon(Icons.menu_rounded);
    expect(menuFinder, findsOneWidget);

    await tester.tap(menuFinder);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 400));
    expect(find.text('Open GitHub Profile'), findsOneWidget);

    expect(tester.takeException(), isNull);
  });

  testWidgets('Copy Email button copies email and updates label', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(1280, 900);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    final fakeLinks = _FakeExternalLinkService();
    final vm = PortfolioViewModel(
      repository: const PortfolioRepository(),
      linkService: fakeLinks,
    );
    addTearDown(vm.dispose);

    await tester.pumpWidget(PortfolioApp(viewModel: vm));
    await tester.pump(const Duration(milliseconds: 100));

    await tester.tap(find.text('Copy Email'));
    await tester.pump();

    expect(fakeLinks.copiedTexts, equals(['adityaiiituse7800@gmail.com']));
    expect(find.text('Email Copied'), findsOneWidget);
    expect(
      find.text('Optional (academic): aditya.240104294@iiitbh.ac.in'),
      findsOneWidget,
    );
    // Advance past the 2-second copy reset timer so no pending timer remains.
    await tester.pump(const Duration(seconds: 3));
    expect(find.text('Copy Email'), findsOneWidget);
  });
}
