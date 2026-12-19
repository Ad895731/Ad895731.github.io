import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:portfolio/data/repositories/portfolio_repository.dart';
import 'package:portfolio/data/services/external_link_service.dart';
import 'package:portfolio/domain/models/portfolio_models.dart';

/// Holds immutable UI state and interaction handlers for the portfolio screen.
class PortfolioViewModel extends ChangeNotifier {
  PortfolioViewModel({
    required PortfolioRepository repository,
    required ExternalLinkService linkService,
  }) : _linkService = linkService,
       data = repository.getPortfolioData();

  final ExternalLinkService _linkService;
  final PortfolioData data;

  ProjectCategory _selectedCategory = ProjectCategory.all;
  ProjectCategory get selectedCategory => _selectedCategory;

  PortfolioSection _activeSection = PortfolioSection.about;
  PortfolioSection get activeSection => _activeSection;

  String? _copiedEmail;
  bool get emailCopied => _copiedEmail == data.email;
  bool get secondaryEmailCopied =>
      data.secondaryEmail != null && _copiedEmail == data.secondaryEmail;

  Timer? _copyResetTimer;

  List<ProjectItem> get filteredProjects {
    return data.projects
        .where((project) => project.matches(_selectedCategory))
        .toList(growable: false);
  }

  void selectCategory(ProjectCategory category) {
    if (_selectedCategory == category) return;
    _selectedCategory = category;
    notifyListeners();
  }

  void setActiveSection(PortfolioSection section) {
    if (_activeSection == section) return;
    _activeSection = section;
    notifyListeners();
  }

  Future<bool> openLink(String url) {
    return _linkService.openUrl(url);
  }

  Future<void> copyEmail([String? targetEmail]) async {
    final value = targetEmail ?? data.email;
    await _linkService.copyText(value);
    _copiedEmail = value;
    notifyListeners();

    _copyResetTimer?.cancel();
    _copyResetTimer = Timer(const Duration(seconds: 2), () {
      _copiedEmail = null;
      notifyListeners();
    });
  }

  @override
  void dispose() {
    _copyResetTimer?.cancel();
    super.dispose();
  }
}
