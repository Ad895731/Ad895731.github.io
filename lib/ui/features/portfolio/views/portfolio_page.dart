import 'package:flutter/material.dart';
import 'package:portfolio/domain/models/portfolio_models.dart';
import 'package:portfolio/ui/core/theme.dart';
import 'package:portfolio/ui/core/widgets/grid_background.dart';
import 'package:portfolio/ui/features/portfolio/view_models/portfolio_view_model.dart';
import 'package:portfolio/ui/features/portfolio/views/widgets/achievements_education_section.dart';
import 'package:portfolio/ui/features/portfolio/views/widgets/contact_footer.dart';
import 'package:portfolio/ui/features/portfolio/views/widgets/experience_section.dart';
import 'package:portfolio/ui/features/portfolio/views/widgets/hero_section.dart';
import 'package:portfolio/ui/features/portfolio/views/widgets/metrics_strip.dart';
import 'package:portfolio/ui/features/portfolio/views/widgets/nav_bar.dart';
import 'package:portfolio/ui/features/portfolio/views/widgets/projects_section.dart';
import 'package:portfolio/ui/features/portfolio/views/widgets/skills_section.dart';

/// Main responsive single-page portfolio view with scroll-spy navigation.
class PortfolioPage extends StatefulWidget {
  const PortfolioPage({super.key, required this.viewModel});

  final PortfolioViewModel viewModel;

  @override
  State<PortfolioPage> createState() => _PortfolioPageState();
}

class _PortfolioPageState extends State<PortfolioPage> {
  final ScrollController _scrollController = ScrollController();
  bool _isScrolled = false;

  final Map<PortfolioSection, GlobalKey> _sectionKeys = {
    for (final section in PortfolioSection.values) section: GlobalKey(),
  };

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _scrollController
      ..removeListener(_onScroll)
      ..dispose();
    super.dispose();
  }

  void _onScroll() {
    final offset = _scrollController.hasClients
        ? _scrollController.offset
        : 0.0;
    final scrolled = offset > 24;
    if (scrolled != _isScrolled) {
      setState(() => _isScrolled = scrolled);
    }

    PortfolioSection current = PortfolioSection.about;
    for (final section in PortfolioSection.values) {
      final ctx = _sectionKeys[section]?.currentContext;
      if (ctx == null) continue;
      final renderObject = ctx.findRenderObject();
      if (renderObject is! RenderBox || !renderObject.hasSize) continue;
      final top = renderObject.localToGlobal(Offset.zero).dy;
      if (top <= 160) {
        current = section;
      }
    }
    widget.viewModel.setActiveSection(current);
  }

  Future<void> _scrollToSection(PortfolioSection section) async {
    widget.viewModel.setActiveSection(section);
    final ctx = _sectionKeys[section]?.currentContext;
    if (ctx == null) return;
    await Scrollable.ensureVisible(
      ctx,
      duration: const Duration(milliseconds: 520),
      curve: Curves.easeOutCubic,
      alignment: 0.08,
    );
  }

  Future<void> _scrollToTop() async {
    widget.viewModel.setActiveSection(PortfolioSection.about);
    if (!_scrollController.hasClients) return;
    await _scrollController.animateTo(
      0,
      duration: const Duration(milliseconds: 520),
      curve: Curves.easeOutCubic,
    );
  }

  Future<void> _handleOpenLink(String url) async {
    final opened = await widget.viewModel.openLink(url);
    if (!mounted || opened) return;
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text('Could not open $url')));
  }

  Future<void> _handleOpenSocial(SocialLink link) async {
    if (link.isPlaceholder) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Update ${link.label} URL in portfolio_repository.dart first.',
          ),
        ),
      );
      return;
    }
    await _handleOpenLink(link.url);
  }

  Future<void> _handleCopyEmail([String? targetEmail]) async {
    final value = targetEmail ?? widget.viewModel.data.email;
    await widget.viewModel.copyEmail(value);
    if (!mounted) return;
    final data = widget.viewModel.data;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          targetEmail == null && data.isEmailPlaceholder
              ? 'Copied placeholder email ($value) — update in portfolio_repository.dart.'
              : 'Copied $value to clipboard.',
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final viewModel = widget.viewModel;
    final data = viewModel.data;

    return Scaffold(
      backgroundColor: PortfolioColors.canvas,
      body: GridBackground(
        child: Stack(
          children: [
            LayoutBuilder(
              builder: (context, constraints) {
                final width = constraints.maxWidth;
                final compact = width < PortfolioSpacing.mobileBreakpoint;
                final horizontalPad = PortfolioSpacing.horizontalPadding(width);
                final sectionGap = compact
                    ? PortfolioSpacing.sectionVerticalMobile
                    : PortfolioSpacing.sectionVerticalDesktop;

                return ListenableBuilder(
                  listenable: viewModel,
                  builder: (context, _) {
                    return SingleChildScrollView(
                      controller: _scrollController,
                      padding: const EdgeInsets.only(top: 68, bottom: 48),
                      child: Center(
                        child: ConstrainedBox(
                          constraints: const BoxConstraints(
                            maxWidth: PortfolioSpacing.maxContentWidth,
                          ),
                          child: Padding(
                            padding: EdgeInsets.symmetric(
                              horizontal: horizontalPad,
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.stretch,
                              children: [
                                KeyedSubtree(
                                  key: _sectionKeys[PortfolioSection.about],
                                  child: HeroSection(
                                    data: data,
                                    onViewProjects: () => _scrollToSection(
                                      PortfolioSection.projects,
                                    ),
                                    onOpenGitHub: () =>
                                        _handleOpenLink(data.githubUrl),
                                    onOpenCodolio: () =>
                                        _handleOpenLink(data.codolioUrl),
                                    onCopyEmail: _handleCopyEmail,
                                    emailCopied: viewModel.emailCopied,
                                  ),
                                ),
                                MetricsStrip(metrics: data.metrics),
                                SizedBox(height: sectionGap),
                                KeyedSubtree(
                                  key: _sectionKeys[PortfolioSection.projects],
                                  child: ProjectsSection(
                                    projects: viewModel.filteredProjects,
                                    selectedCategory:
                                        viewModel.selectedCategory,
                                    onSelectCategory: viewModel.selectCategory,
                                    onOpenLink: _handleOpenLink,
                                    compact: compact,
                                  ),
                                ),
                                SizedBox(height: sectionGap),
                                KeyedSubtree(
                                  key:
                                      _sectionKeys[PortfolioSection.experience],
                                  child: ExperienceSection(
                                    items: data.experience,
                                    compact: compact,
                                  ),
                                ),
                                SizedBox(height: sectionGap),
                                KeyedSubtree(
                                  key: _sectionKeys[PortfolioSection.skills],
                                  child: SkillsSection(
                                    categories: data.skillCategories,
                                    compact: compact,
                                  ),
                                ),
                                SizedBox(height: sectionGap),
                                KeyedSubtree(
                                  key: _sectionKeys[PortfolioSection.education],
                                  child: AchievementsEducationSection(
                                    education: data.education,
                                    achievements: data.achievements,
                                    onOpenLink: _handleOpenLink,
                                    compact: compact,
                                  ),
                                ),
                                SizedBox(height: sectionGap),
                                KeyedSubtree(
                                  key: _sectionKeys[PortfolioSection.contact],
                                  child: ContactFooter(
                                    data: data,
                                    emailCopied: viewModel.emailCopied,
                                    secondaryEmailCopied:
                                        viewModel.secondaryEmailCopied,
                                    onCopyEmail: _handleCopyEmail,
                                    onCopySecondaryEmail: () =>
                                        _handleCopyEmail(data.secondaryEmail),
                                    onOpenSocial: _handleOpenSocial,
                                    onScrollToTop: _scrollToTop,
                                    compact: compact,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    );
                  },
                );
              },
            ),
            Positioned(
              top: 0,
              left: 0,
              right: 0,
              child: ListenableBuilder(
                listenable: viewModel,
                builder: (context, _) {
                  return PortfolioNavBar(
                    monogram: data.monogram,
                    activeSection: viewModel.activeSection,
                    onSelectSection: _scrollToSection,
                    onOpenGitHub: () => _handleOpenLink(data.githubUrl),
                    onTapBrand: _scrollToTop,
                    isScrolled: _isScrolled,
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
