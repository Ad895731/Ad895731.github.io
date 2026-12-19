import 'package:flutter/material.dart';
import 'package:portfolio/ui/core/theme.dart';

/// Consistent section heading featuring monospace index code and divider.
class SectionHeader extends StatelessWidget {
  const SectionHeader({
    super.key,
    required this.indexCode,
    required this.eyebrow,
    required this.title,
    this.subtitle,
    this.compact = false,
  });

  final String indexCode;
  final String eyebrow;
  final String title;
  final String? subtitle;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              indexCode,
              style: PortfolioTypography.mono(
                size: 12,
                color: PortfolioColors.accentBright,
                weight: FontWeight.w600,
              ),
            ),
            const SizedBox(width: 10),
            Container(
              width: 24,
              height: 1,
              color: PortfolioColors.accentBorder,
            ),
            const SizedBox(width: 10),
            Flexible(
              child: Text(
                eyebrow.toUpperCase(),
                style: PortfolioTypography.mono(
                  size: 12,
                  color: PortfolioColors.textMuted,
                  letterSpacing: 1.4,
                ),
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
        const SizedBox(height: 14),
        Text(title, style: PortfolioTypography.sectionTitle(compact)),
        if (subtitle != null) ...[
          const SizedBox(height: 10),
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 660),
            child: Text(
              subtitle!,
              style: PortfolioTypography.body(size: compact ? 15 : 16),
            ),
          ),
        ],
      ],
    );
  }
}
