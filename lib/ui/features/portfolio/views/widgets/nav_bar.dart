import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:portfolio/domain/models/portfolio_models.dart';
import 'package:portfolio/ui/core/theme.dart';
import 'package:portfolio/ui/core/widgets/interactive_button.dart';

/// Sticky blurred navigation bar adapting smoothly between desktop and mobile.
class PortfolioNavBar extends StatelessWidget {
  const PortfolioNavBar({
    super.key,
    required this.monogram,
    required this.activeSection,
    required this.onSelectSection,
    required this.onOpenGitHub,
    required this.onTapBrand,
    required this.isScrolled,
  });

  final String monogram;
  final PortfolioSection activeSection;
  final ValueChanged<PortfolioSection> onSelectSection;
  final VoidCallback onOpenGitHub;
  final VoidCallback onTapBrand;
  final bool isScrolled;

  static const List<PortfolioSection> _navItems = [
    PortfolioSection.projects,
    PortfolioSection.experience,
    PortfolioSection.skills,
    PortfolioSection.education,
    PortfolioSection.contact,
  ];

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.maxWidth;
        final isCompact = width < 860;
        final horizontalPad = PortfolioSpacing.horizontalPadding(width);

        return ClipRect(
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 14, sigmaY: 14),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              height: 68,
              decoration: BoxDecoration(
                color: isScrolled
                    ? const Color(0xD9090B0E)
                    : const Color(0x99090B0E),
                border: Border(
                  bottom: BorderSide(
                    color: isScrolled
                        ? PortfolioColors.border
                        : Colors.transparent,
                  ),
                ),
              ),
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(
                    maxWidth: PortfolioSpacing.maxContentWidth,
                  ),
                  child: Padding(
                    padding: EdgeInsets.symmetric(horizontal: horizontalPad),
                    child: Row(
                      children: [
                        _BrandMark(monogram: monogram, onTap: onTapBrand),
                        const Spacer(),
                        if (!isCompact) ...[
                          for (final section in _navItems)
                            Padding(
                              padding: const EdgeInsets.only(left: 6),
                              child: _NavLink(
                                section: section,
                                active: activeSection == section,
                                onTap: () => onSelectSection(section),
                              ),
                            ),
                          const SizedBox(width: 14),
                          PortfolioButton(
                            label: 'GitHub',
                            icon: Icons.open_in_new_rounded,
                            variant: PortfolioButtonVariant.secondary,
                            padding: const EdgeInsets.symmetric(
                              horizontal: 14,
                              vertical: 9,
                            ),
                            onPressed: onOpenGitHub,
                          ),
                        ] else ...[
                          IconButton(
                            tooltip: 'Navigation menu',
                            onPressed: () => _openMobileMenu(context),
                            icon: const Icon(
                              Icons.menu_rounded,
                              color: PortfolioColors.textPrimary,
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  void _openMobileMenu(BuildContext context) {
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: PortfolioColors.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
        side: BorderSide(color: PortfolioColors.border),
      ),
      builder: (sheetContext) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Center(
                  child: Container(
                    width: 40,
                    height: 4,
                    decoration: BoxDecoration(
                      color: PortfolioColors.borderStrong,
                      borderRadius: BorderRadius.circular(999),
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                for (final section in _navItems)
                  ListTile(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                    leading: Text(
                      section.indexCode,
                      style: PortfolioTypography.mono(
                        size: 12,
                        color: PortfolioColors.accentBright,
                      ),
                    ),
                    title: Text(
                      section.label,
                      style: PortfolioTypography.body(
                        size: 16,
                        color: PortfolioColors.textPrimary,
                        weight: FontWeight.w500,
                      ),
                    ),
                    trailing: const Icon(
                      Icons.arrow_forward_rounded,
                      size: 16,
                      color: PortfolioColors.textMuted,
                    ),
                    onTap: () {
                      Navigator.of(sheetContext).pop();
                      onSelectSection(section);
                    },
                  ),
                const SizedBox(height: 12),
                PortfolioButton(
                  label: 'Open GitHub Profile',
                  icon: Icons.open_in_new_rounded,
                  onPressed: () {
                    Navigator.of(sheetContext).pop();
                    onOpenGitHub();
                  },
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _BrandMark extends StatefulWidget {
  const _BrandMark({required this.monogram, required this.onTap});

  final String monogram;
  final VoidCallback onTap;

  @override
  State<_BrandMark> createState() => _BrandMarkState();
}

class _BrandMarkState extends State<_BrandMark> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            AnimatedContainer(
              duration: const Duration(milliseconds: 160),
              width: 34,
              height: 34,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: _hovered
                    ? PortfolioColors.accentSoft
                    : PortfolioColors.surface,
                borderRadius: BorderRadius.circular(9),
                border: Border.all(
                  color: _hovered
                      ? PortfolioColors.accentBright
                      : PortfolioColors.borderStrong,
                ),
              ),
              child: Text(
                widget.monogram,
                style: PortfolioTypography.mono(
                  size: 12,
                  color: PortfolioColors.accentBright,
                  weight: FontWeight.w700,
                ),
              ),
            ),
            const SizedBox(width: 10),
            Text(
              'aditya.dev',
              style: PortfolioTypography.mono(
                size: 13.5,
                color: PortfolioColors.textPrimary,
                weight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _NavLink extends StatefulWidget {
  const _NavLink({
    required this.section,
    required this.active,
    required this.onTap,
  });

  final PortfolioSection section;
  final bool active;
  final VoidCallback onTap;

  @override
  State<_NavLink> createState() => _NavLinkState();
}

class _NavLinkState extends State<_NavLink> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final highlighted = widget.active || _hovered;
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 150),
          padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 7),
          decoration: BoxDecoration(
            color: widget.active
                ? PortfolioColors.accentSoft
                : Colors.transparent,
            borderRadius: BorderRadius.circular(8),
          ),
          child: Text(
            widget.section.label,
            style: PortfolioTypography.body(
              size: 13.5,
              color: highlighted
                  ? PortfolioColors.textPrimary
                  : PortfolioColors.textSecondary,
              weight: widget.active ? FontWeight.w600 : FontWeight.w500,
              height: 1.1,
            ),
          ),
        ),
      ),
    );
  }
}
