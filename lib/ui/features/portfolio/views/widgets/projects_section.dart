import 'package:flutter/material.dart';
import 'package:portfolio/domain/models/portfolio_models.dart';
import 'package:portfolio/ui/core/theme.dart';
import 'package:portfolio/ui/core/widgets/glass_card.dart';
import 'package:portfolio/ui/core/widgets/interactive_button.dart';
import 'package:portfolio/ui/core/widgets/section_header.dart';
import 'package:portfolio/ui/core/widgets/tech_chip.dart';

/// Filterable engineering project showcase with interactive detail modal.
class ProjectsSection extends StatelessWidget {
  const ProjectsSection({
    super.key,
    required this.projects,
    required this.selectedCategory,
    required this.onSelectCategory,
    required this.onOpenLink,
    required this.compact,
  });

  final List<ProjectItem> projects;
  final ProjectCategory selectedCategory;
  final ValueChanged<ProjectCategory> onSelectCategory;
  final ValueChanged<String> onOpenLink;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionHeader(
          indexCode: PortfolioSection.projects.indexCode,
          eyebrow: 'Selected Work',
          title: 'Built for speed, accuracy & safety.',
          subtitle:
              'Production-minded systems spanning mobile marketplaces, '
              'computer-vision pipelines, and explainable ML with RAG.',
          compact: compact,
        ),
        const SizedBox(height: 28),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            for (final category in ProjectCategory.values)
              _FilterPill(
                label: category.label,
                selected: selectedCategory == category,
                onTap: () => onSelectCategory(category),
              ),
          ],
        ),
        const SizedBox(height: 28),
        LayoutBuilder(
          builder: (context, constraints) {
            final isWide = constraints.maxWidth >= 820;

            if (!isWide || projects.length == 1) {
              return Column(
                children: [
                  for (var i = 0; i < projects.length; i++) ...[
                    _ProjectCard(
                      project: projects[i],
                      wideLayout: isWide && projects.length == 1,
                      stretchHeight: false,
                      onOpenDetails: () =>
                          _showProjectModal(context, projects[i]),
                      onOpenLink: () => onOpenLink(projects[i].linkUrl),
                    ),
                    if (i < projects.length - 1) const SizedBox(height: 20),
                  ],
                ],
              );
            }

            if (selectedCategory == ProjectCategory.all &&
                projects.length == 3) {
              return Column(
                children: [
                  _ProjectCard(
                    project: projects[0],
                    wideLayout: true,
                    stretchHeight: false,
                    onOpenDetails: () =>
                        _showProjectModal(context, projects[0]),
                    onOpenLink: () => onOpenLink(projects[0].linkUrl),
                  ),
                  const SizedBox(height: 20),
                  IntrinsicHeight(
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Expanded(
                          child: _ProjectCard(
                            project: projects[1],
                            wideLayout: false,
                            stretchHeight: true,
                            onOpenDetails: () =>
                                _showProjectModal(context, projects[1]),
                            onOpenLink: () => onOpenLink(projects[1].linkUrl),
                          ),
                        ),
                        const SizedBox(width: 20),
                        Expanded(
                          child: _ProjectCard(
                            project: projects[2],
                            wideLayout: false,
                            stretchHeight: true,
                            onOpenDetails: () =>
                                _showProjectModal(context, projects[2]),
                            onOpenLink: () => onOpenLink(projects[2].linkUrl),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              );
            }

            final rows = <Widget>[];
            for (var i = 0; i < projects.length; i += 2) {
              rows.add(
                IntrinsicHeight(
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Expanded(
                        child: _ProjectCard(
                          project: projects[i],
                          wideLayout: false,
                          stretchHeight: true,
                          onOpenDetails: () =>
                              _showProjectModal(context, projects[i]),
                          onOpenLink: () => onOpenLink(projects[i].linkUrl),
                        ),
                      ),
                      const SizedBox(width: 20),
                      Expanded(
                        child: i + 1 < projects.length
                            ? _ProjectCard(
                                project: projects[i + 1],
                                wideLayout: false,
                                stretchHeight: true,
                                onOpenDetails: () =>
                                    _showProjectModal(context, projects[i + 1]),
                                onOpenLink: () =>
                                    onOpenLink(projects[i + 1].linkUrl),
                              )
                            : const SizedBox.shrink(),
                      ),
                    ],
                  ),
                ),
              );
              if (i + 2 < projects.length) {
                rows.add(const SizedBox(height: 20));
              }
            }
            return Column(children: rows);
          },
        ),
      ],
    );
  }

  void _showProjectModal(BuildContext context, ProjectItem project) {
    showDialog<void>(
      context: context,
      builder: (dialogContext) {
        return Dialog(
          backgroundColor: PortfolioColors.surface,
          insetPadding: const EdgeInsets.symmetric(
            horizontal: 20,
            vertical: 28,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(18),
            side: const BorderSide(color: PortfolioColors.borderStrong),
          ),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 680),
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(28),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              '${project.year} · ${project.subtitle}',
                              style: PortfolioTypography.mono(
                                size: 12,
                                color: PortfolioColors.accentBright,
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              project.title,
                              style: PortfolioTypography.cardTitle(size: 26),
                            ),
                          ],
                        ),
                      ),
                      IconButton(
                        tooltip: 'Close',
                        onPressed: () => Navigator.of(dialogContext).pop(),
                        icon: const Icon(
                          Icons.close_rounded,
                          color: PortfolioColors.textSecondary,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Wrap(
                    spacing: 10,
                    runSpacing: 8,
                    children: [
                      _MetricBadge(text: project.primaryMetric),
                      _MetricBadge(text: project.secondaryMetric),
                    ],
                  ),
                  const SizedBox(height: 22),
                  const Divider(color: PortfolioColors.border, height: 1),
                  const SizedBox(height: 20),
                  Text(
                    'KEY ENGINEERING HIGHLIGHTS',
                    style: PortfolioTypography.mono(
                      size: 11.5,
                      color: PortfolioColors.textMuted,
                      letterSpacing: 1.2,
                    ),
                  ),
                  const SizedBox(height: 14),
                  for (final bullet in project.bullets)
                    Padding(
                      padding: const EdgeInsets.only(bottom: 12),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(top: 8),
                            child: Container(
                              width: 5,
                              height: 5,
                              decoration: const BoxDecoration(
                                color: PortfolioColors.accentBright,
                                shape: BoxShape.circle,
                              ),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Text(
                              bullet,
                              style: PortfolioTypography.body(
                                size: 14.5,
                                color: PortfolioColors.textPrimary,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  const SizedBox(height: 12),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      for (final tech in project.techStack)
                        TechChip(label: tech),
                    ],
                  ),
                  const SizedBox(height: 26),
                  Wrap(
                    spacing: 12,
                    runSpacing: 10,
                    children: [
                      PortfolioButton(
                        label: project.linkLabel,
                        icon: project.isLiveDemo
                            ? Icons.open_in_new_rounded
                            : Icons.code_rounded,
                        onPressed: () => onOpenLink(project.linkUrl),
                      ),
                      PortfolioButton(
                        label: 'Close',
                        variant: PortfolioButtonVariant.secondary,
                        onPressed: () => Navigator.of(dialogContext).pop(),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

class _FilterPill extends StatefulWidget {
  const _FilterPill({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  State<_FilterPill> createState() => _FilterPillState();
}

class _FilterPillState extends State<_FilterPill> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final active = widget.selected;
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 160),
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
          decoration: BoxDecoration(
            color: active
                ? PortfolioColors.accentSoft
                : _hovered
                ? PortfolioColors.surfaceElevated
                : PortfolioColors.surface,
            borderRadius: BorderRadius.circular(999),
            border: Border.all(
              color: active
                  ? PortfolioColors.accentBright
                  : _hovered
                  ? PortfolioColors.borderStrong
                  : PortfolioColors.border,
            ),
          ),
          child: Text(
            widget.label,
            style: PortfolioTypography.mono(
              size: 12,
              color: active
                  ? PortfolioColors.accentBright
                  : PortfolioColors.textSecondary,
              weight: active ? FontWeight.w600 : FontWeight.w500,
            ),
          ),
        ),
      ),
    );
  }
}

class _ProjectCard extends StatelessWidget {
  const _ProjectCard({
    required this.project,
    required this.wideLayout,
    required this.stretchHeight,
    required this.onOpenDetails,
    required this.onOpenLink,
  });

  final ProjectItem project;
  final bool wideLayout;
  final bool stretchHeight;
  final VoidCallback onOpenDetails;
  final VoidCallback onOpenLink;

  @override
  Widget build(BuildContext context) {
    final headerMeta = Row(
      children: [
        Text(
          project.year,
          style: PortfolioTypography.mono(
            size: 12,
            color: PortfolioColors.textMuted,
          ),
        ),
        const SizedBox(width: 8),
        if (project.isFeatured)
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
            decoration: BoxDecoration(
              color: PortfolioColors.accentSoft,
              borderRadius: BorderRadius.circular(6),
              border: Border.all(color: PortfolioColors.accentBorder),
            ),
            child: Text(
              'FEATURED',
              style: PortfolioTypography.mono(
                size: 10,
                color: PortfolioColors.accentBright,
                weight: FontWeight.w600,
                letterSpacing: 0.8,
              ),
            ),
          ),
        const Spacer(),
        _SmallIconAction(
          tooltip: project.linkLabel,
          icon: project.isLiveDemo
              ? Icons.open_in_new_rounded
              : Icons.code_rounded,
          onTap: onOpenLink,
        ),
      ],
    );

    final mainDetails = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        headerMeta,
        const SizedBox(height: 16),
        Text(project.title, style: PortfolioTypography.cardTitle(size: 22)),
        const SizedBox(height: 4),
        Text(
          project.subtitle,
          style: PortfolioTypography.body(
            size: 13.5,
            color: PortfolioColors.accentBright,
            weight: FontWeight.w500,
            height: 1.3,
          ),
        ),
        const SizedBox(height: 14),
        Text(
          project.summary,
          style: PortfolioTypography.body(size: 14.5, height: 1.6),
        ),
        const SizedBox(height: 18),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            _MetricBadge(text: project.primaryMetric),
            _MetricBadge(text: project.secondaryMetric),
          ],
        ),
      ],
    );

    final footerBlock = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Wrap(
          spacing: 6,
          runSpacing: 6,
          children: [
            for (final tech in project.techStack) TechChip(label: tech),
          ],
        ),
        const SizedBox(height: 18),
        Row(
          children: [
            Text(
              'Read breakdown',
              style: PortfolioTypography.mono(
                size: 12,
                color: PortfolioColors.textPrimary,
                weight: FontWeight.w500,
              ),
            ),
            const SizedBox(width: 6),
            const Icon(
              Icons.arrow_forward_rounded,
              size: 15,
              color: PortfolioColors.accentBright,
            ),
          ],
        ),
      ],
    );

    return GlassCard(
      onTap: onOpenDetails,
      padding: EdgeInsets.all(wideLayout ? 28 : 24),
      child: wideLayout
          ? Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(flex: 5, child: mainDetails),
                const SizedBox(width: 32),
                Expanded(
                  flex: 4,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 4),
                      Text(
                        'ARCHITECTURE & IMPACT',
                        style: PortfolioTypography.mono(
                          size: 11,
                          color: PortfolioColors.textMuted,
                          letterSpacing: 1.2,
                        ),
                      ),
                      const SizedBox(height: 12),
                      for (final bullet in project.bullets.take(2))
                        Padding(
                          padding: const EdgeInsets.only(bottom: 10),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Padding(
                                padding: const EdgeInsets.only(top: 7),
                                child: Container(
                                  width: 4,
                                  height: 4,
                                  decoration: const BoxDecoration(
                                    color: PortfolioColors.accentBright,
                                    shape: BoxShape.circle,
                                  ),
                                ),
                              ),
                              const SizedBox(width: 10),
                              Expanded(
                                child: Text(
                                  bullet,
                                  style: PortfolioTypography.body(
                                    size: 13.5,
                                    height: 1.55,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      const SizedBox(height: 12),
                      footerBlock,
                    ],
                  ),
                ),
              ],
            )
          : Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: stretchHeight ? MainAxisSize.max : MainAxisSize.min,
              children: [
                mainDetails,
                if (stretchHeight) const Spacer(),
                const SizedBox(height: 20),
                footerBlock,
              ],
            ),
    );
  }
}

class _MetricBadge extends StatelessWidget {
  const _MetricBadge({required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: PortfolioColors.canvas,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: PortfolioColors.borderStrong),
      ),
      child: Text(
        text,
        style: PortfolioTypography.mono(
          size: 11.5,
          color: PortfolioColors.accentBright,
          weight: FontWeight.w600,
        ),
      ),
    );
  }
}

class _SmallIconAction extends StatefulWidget {
  const _SmallIconAction({
    required this.tooltip,
    required this.icon,
    required this.onTap,
  });

  final String tooltip;
  final IconData icon;
  final VoidCallback onTap;

  @override
  State<_SmallIconAction> createState() => _SmallIconActionState();
}

class _SmallIconActionState extends State<_SmallIconAction> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: widget.tooltip,
      child: MouseRegion(
        cursor: SystemMouseCursors.click,
        onEnter: (_) => setState(() => _hovered = true),
        onExit: (_) => setState(() => _hovered = false),
        child: GestureDetector(
          onTap: widget.onTap,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 140),
            width: 34,
            height: 34,
            decoration: BoxDecoration(
              color: _hovered
                  ? PortfolioColors.accentSoft
                  : PortfolioColors.canvas,
              borderRadius: BorderRadius.circular(9),
              border: Border.all(
                color: _hovered
                    ? PortfolioColors.accentBorder
                    : PortfolioColors.border,
              ),
            ),
            child: Icon(
              widget.icon,
              size: 16,
              color: _hovered
                  ? PortfolioColors.accentBright
                  : PortfolioColors.textSecondary,
            ),
          ),
        ),
      ),
    );
  }
}
