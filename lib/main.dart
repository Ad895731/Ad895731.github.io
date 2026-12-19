import 'package:flutter/material.dart';
import 'package:portfolio/data/repositories/portfolio_repository.dart';
import 'package:portfolio/data/services/external_link_service.dart';
import 'package:portfolio/ui/core/theme.dart';
import 'package:portfolio/ui/features/portfolio/view_models/portfolio_view_model.dart';
import 'package:portfolio/ui/features/portfolio/views/portfolio_page.dart';

void main() {
  runApp(const PortfolioApp());
}

class PortfolioApp extends StatefulWidget {
  const PortfolioApp({super.key, this.viewModel});

  final PortfolioViewModel? viewModel;

  @override
  State<PortfolioApp> createState() => _PortfolioAppState();
}

class _PortfolioAppState extends State<PortfolioApp> {
  late final PortfolioViewModel _viewModel;
  late final bool _ownsViewModel;

  @override
  void initState() {
    super.initState();
    _ownsViewModel = widget.viewModel == null;
    _viewModel =
        widget.viewModel ??
        PortfolioViewModel(
          repository: const PortfolioRepository(),
          linkService: const ExternalLinkService(),
        );
  }

  @override
  void dispose() {
    if (_ownsViewModel) {
      _viewModel.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: '${_viewModel.data.name} — Software Engineer',
      debugShowCheckedModeBanner: false,
      theme: buildPortfolioTheme(),
      home: PortfolioPage(viewModel: _viewModel),
    );
  }
}
