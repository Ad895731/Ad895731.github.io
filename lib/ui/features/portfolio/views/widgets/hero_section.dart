import 'package:flutter/material.dart';
import 'package:portfolio/domain/models/portfolio_models.dart';
import 'package:portfolio/ui/core/theme.dart';
import 'package:portfolio/ui/core/widgets/interactive_button.dart';
import 'package:portfolio/ui/core/widgets/status_badge.dart';

/// Above-the-fold split hero with editorial headline and profile JSON panel.
class HeroSection extends StatelessWidget {
  const HeroSection({
    super.key,
    required this.data,
    required this.onViewProjects,
    required this.onOpenGitHub,
    required this.onOpenCodolio,
    required this.onCopyEmail,
    required this.emailCopied,
  });

  final PortfolioData data;
  final VoidCallback onViewProjects;
  final VoidCallback onOpenGitHub;
  final VoidCallback onOpenCodolio;
  final VoidCallback onCopyEmail;
  final bool emailCopied;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.maxWidth;
        final isWide = width >= 880;
        final isCompact = width < 560;

        final headlineSize = width >= 1060
            ? 60.0
            : width >= 880
            ? 50.0
            : width >= 560
            ? 44.0
            : 36.0;

        final introColumn = Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            StatusBadge(text: data.availabilityText),
            SizedBox(height: isCompact ? 22 : 28),
            Text(
              data.name,
              style: PortfolioTypography.mono(
                size: isCompact ? 13 : 14,
                color: PortfolioColors.textSecondary,
                weight: FontWeight.w500,
                letterSpacing: 0.4,
              ),
            ),
            const SizedBox(height: 10),
            Text(
              data.headline,
              style: PortfolioTypography.display(headlineSize),
            ),
            const SizedBox(height: 18),
            ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 560),
              child: Text(
                data.subheadline,
                style: PortfolioTypography.body(size: isCompact ? 15.5 : 17),
              ),
            ),
            const SizedBox(height: 14),
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(
                  Icons.school_outlined,
                  size: 16,
                  color: PortfolioColors.accentBright,
                ),
                const SizedBox(width: 8),
                Flexible(
                  child: Text(
                    data.roleLine,
                    style: PortfolioTypography.mono(
                      size: 12.5,
                      color: PortfolioColors.textMuted,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 30),
            Wrap(
              spacing: 12,
              runSpacing: 12,
              children: [
                PortfolioButton(
                  label: 'Explore Projects',
                  trailingIcon: Icons.arrow_downward_rounded,
                  onPressed: onViewProjects,
                ),
                PortfolioButton(
                  label: 'GitHub',
                  icon: Icons.code_rounded,
                  variant: PortfolioButtonVariant.secondary,
                  onPressed: onOpenGitHub,
                ),
                PortfolioButton(
                  label: emailCopied ? 'Email Copied' : 'Copy Email',
                  icon: emailCopied ? Icons.check_rounded : Icons.copy_rounded,
                  variant: PortfolioButtonVariant.subtle,
                  onPressed: onCopyEmail,
                ),
              ],
            ),
          ],
        );

        final terminalPanel = _ProfileTerminalCard(
          snapshot: data.terminalSnapshot,
          location: data.location,
          onOpenCodolio: onOpenCodolio,
        );

        return Padding(
          padding: EdgeInsets.only(
            top: isWide ? 84 : 52,
            bottom: isWide ? 64 : 44,
          ),
          child: isWide
              ? Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Expanded(flex: 6, child: introColumn),
                    const SizedBox(width: 48),
                    Expanded(flex: 4, child: terminalPanel),
                  ],
                )
              : Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    introColumn,
                    const SizedBox(height: 38),
                    terminalPanel,
                  ],
                ),
        );
      },
    );
  }
}

class _ProfileTerminalCard extends StatelessWidget {
  const _ProfileTerminalCard({
    required this.snapshot,
    required this.location,
    required this.onOpenCodolio,
  });

  final Map<String, String> snapshot;
  final String location;
  final VoidCallback onOpenCodolio;

  @override
  Widget build(BuildContext context) {
    final entries = snapshot.entries.toList(growable: false);

    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFF0C1015),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: PortfolioColors.borderStrong),
        boxShadow: const [
          BoxShadow(
            color: Color(0x2A000000),
            blurRadius: 40,
            offset: Offset(0, 18),
          ),
          BoxShadow(
            color: Color(0x1410B981),
            blurRadius: 48,
            offset: Offset(0, 0),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: const BoxDecoration(
              border: Border(bottom: BorderSide(color: PortfolioColors.border)),
            ),
            child: Row(
              children: [
                const _Dot(color: Color(0xFFEF4444)),
                const SizedBox(width: 7),
                const _Dot(color: Color(0xFFF59E0B)),
                const SizedBox(width: 7),
                const _Dot(color: PortfolioColors.accent),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    '~/aditya/profile.json',
                    style: PortfolioTypography.mono(
                      size: 11.5,
                      color: PortfolioColors.textMuted,
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 18, 20, 18),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '{',
                  style: PortfolioTypography.mono(
                    size: 13,
                    color: PortfolioColors.textMuted,
                  ),
                ),
                const SizedBox(height: 6),
                for (var i = 0; i < entries.length; i++)
                  Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 5,
                    ),
                    child: RichText(
                      text: TextSpan(
                        style: PortfolioTypography.mono(size: 12.5),
                        children: [
                          TextSpan(
                            text: '"${entries[i].key}"',
                            style: const TextStyle(
                              color: PortfolioColors.accentBright,
                            ),
                          ),
                          const TextSpan(
                            text: ': ',
                            style: TextStyle(color: PortfolioColors.textMuted),
                          ),
                          TextSpan(
                            text: '"${entries[i].value}"',
                            style: const TextStyle(
                              color: PortfolioColors.textPrimary,
                            ),
                          ),
                          if (i < entries.length - 1)
                            const TextSpan(
                              text: ',',
                              style: TextStyle(
                                color: PortfolioColors.textMuted,
                              ),
                            ),
                        ],
                      ),
                    ),
                  ),
                const SizedBox(height: 6),
                Text(
                  '}',
                  style: PortfolioTypography.mono(
                    size: 13,
                    color: PortfolioColors.textMuted,
                  ),
                ),
                const SizedBox(height: 16),
                const Divider(color: PortfolioColors.border, height: 1),
                const SizedBox(height: 14),
                Row(
                  children: [
                    const Icon(
                      Icons.location_on_outlined,
                      size: 14,
                      color: PortfolioColors.textMuted,
                    ),
                    const SizedBox(width: 6),
                    Expanded(
                      child: Text(
                        location,
                        style: PortfolioTypography.mono(
                          size: 11.5,
                          color: PortfolioColors.textMuted,
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    MouseRegion(
                      cursor: SystemMouseCursors.click,
                      child: GestureDetector(
                        onTap: onOpenCodolio,
                        child: Text(
                          'codolio →',
                          style: PortfolioTypography.mono(
                            size: 11.5,
                            color: PortfolioColors.accentBright,
                            weight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _Dot extends StatelessWidget {
  const _Dot({required this.color});

  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 9,
      height: 9,
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.78),
        shape: BoxShape.circle,
      ),
    );
  }
}
