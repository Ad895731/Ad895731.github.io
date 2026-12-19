import 'package:flutter/material.dart';
import 'package:portfolio/domain/models/portfolio_models.dart';
import 'package:portfolio/ui/core/theme.dart';
import 'package:portfolio/ui/core/widgets/glass_card.dart';
import 'package:portfolio/ui/core/widgets/section_header.dart';
import 'package:portfolio/ui/core/widgets/tech_chip.dart';

/// Minimal vertical timeline for internship experience and campus leadership.
class ExperienceSection extends StatelessWidget {
  const ExperienceSection({
    super.key,
    required this.items,
    required this.compact,
  });

  final List<ExperienceItem> items;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionHeader(
          indexCode: PortfolioSection.experience.indexCode,
          eyebrow: 'Experience & Leadership',
          title: 'Shipping code & supporting peers.',
          subtitle:
              'Hands-on product engineering in Flutter alongside campus '
              'placement coordination and mentorship.',
          compact: compact,
        ),
        const SizedBox(height: 32),
        for (var i = 0; i < items.length; i++)
          _TimelineEntry(
            item: items[i],
            isLast: i == items.length - 1,
            compact: compact,
          ),
      ],
    );
  }
}

class _TimelineEntry extends StatelessWidget {
  const _TimelineEntry({
    required this.item,
    required this.isLast,
    required this.compact,
  });

  final ExperienceItem item;
  final bool isLast;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SizedBox(
            width: compact ? 24 : 36,
            child: Column(
              children: [
                const SizedBox(height: 28),
                Container(
                  width: 11,
                  height: 11,
                  decoration: BoxDecoration(
                    color: item.isLeadership
                        ? PortfolioColors.surface
                        : PortfolioColors.accentBright,
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: item.isLeadership
                          ? PortfolioColors.borderStrong
                          : PortfolioColors.accentBright,
                      width: 2,
                    ),
                    boxShadow: item.isLeadership
                        ? const []
                        : const [
                            BoxShadow(color: Color(0x6610B981), blurRadius: 10),
                          ],
                  ),
                ),
                if (!isLast)
                  Expanded(
                    child: Container(
                      width: 1,
                      margin: const EdgeInsets.symmetric(vertical: 6),
                      color: PortfolioColors.border,
                    ),
                  ),
              ],
            ),
          ),
          Expanded(
            child: Padding(
              padding: EdgeInsets.only(bottom: isLast ? 0 : 18),
              child: GlassCard(
                highlightAccent: !item.isLeadership,
                padding: EdgeInsets.all(compact ? 20 : 24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Wrap(
                      alignment: WrapAlignment.spaceBetween,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      spacing: 12,
                      runSpacing: 6,
                      children: [
                        Text(
                          item.role,
                          style: PortfolioTypography.cardTitle(size: 19),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: PortfolioColors.canvas,
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(color: PortfolioColors.border),
                          ),
                          child: Text(
                            item.period,
                            style: PortfolioTypography.mono(
                              size: 11.5,
                              color: PortfolioColors.textSecondary,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    Text(
                      '${item.organization} · ${item.context} · ${item.location}',
                      style: PortfolioTypography.body(
                        size: 13.5,
                        color: item.isLeadership
                            ? PortfolioColors.textSecondary
                            : PortfolioColors.accentBright,
                        weight: FontWeight.w500,
                        height: 1.4,
                      ),
                    ),
                    const SizedBox(height: 14),
                    for (final bullet in item.bullets)
                      Padding(
                        padding: const EdgeInsets.only(bottom: 8),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Padding(
                              padding: const EdgeInsets.only(top: 8),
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
                                  size: 14.5,
                                  height: 1.55,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    const SizedBox(height: 10),
                    Wrap(
                      spacing: 6,
                      runSpacing: 6,
                      children: [
                        for (final tag in item.tags) TechChip(label: tag),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
