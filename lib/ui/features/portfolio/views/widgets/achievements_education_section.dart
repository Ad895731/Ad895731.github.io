import 'package:flutter/material.dart';
import 'package:portfolio/domain/models/portfolio_models.dart';
import 'package:portfolio/ui/core/theme.dart';
import 'package:portfolio/ui/core/widgets/glass_card.dart';
import 'package:portfolio/ui/core/widgets/section_header.dart';

/// Combined education and competitive programming achievements section.
class AchievementsEducationSection extends StatelessWidget {
  const AchievementsEducationSection({
    super.key,
    required this.education,
    required this.achievements,
    required this.onOpenLink,
    required this.compact,
  });

  final List<EducationItem> education;
  final List<AchievementItem> achievements;
  final ValueChanged<String> onOpenLink;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionHeader(
          indexCode: PortfolioSection.education.indexCode,
          eyebrow: 'Education & Recognition',
          title: 'Foundations & problem solving.',
          compact: compact,
        ),
        const SizedBox(height: 32),
        LayoutBuilder(
          builder: (context, constraints) {
            final isWide = constraints.maxWidth >= 820;

            final educationColumn = Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'EDUCATION',
                  style: PortfolioTypography.mono(
                    size: 11.5,
                    color: PortfolioColors.textMuted,
                    letterSpacing: 1.3,
                  ),
                ),
                const SizedBox(height: 14),
                for (var i = 0; i < education.length; i++) ...[
                  _EducationCard(item: education[i]),
                  if (i < education.length - 1) const SizedBox(height: 14),
                ],
              ],
            );

            final achievementsColumn = Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'ACHIEVEMENTS & LEADERSHIP',
                  style: PortfolioTypography.mono(
                    size: 11.5,
                    color: PortfolioColors.textMuted,
                    letterSpacing: 1.3,
                  ),
                ),
                const SizedBox(height: 14),
                for (var i = 0; i < achievements.length; i++) ...[
                  _AchievementCard(
                    item: achievements[i],
                    onOpenLink: onOpenLink,
                  ),
                  if (i < achievements.length - 1) const SizedBox(height: 14),
                ],
              ],
            );

            if (isWide) {
              return Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(child: educationColumn),
                  const SizedBox(width: 24),
                  Expanded(child: achievementsColumn),
                ],
              );
            }

            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                educationColumn,
                const SizedBox(height: 28),
                achievementsColumn,
              ],
            );
          },
        ),
      ],
    );
  }
}

class _EducationCard extends StatelessWidget {
  const _EducationCard({required this.item});

  final EducationItem item;

  @override
  Widget build(BuildContext context) {
    return GlassCard(
      padding: const EdgeInsets.all(22),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: double.infinity,
            child: Wrap(
              alignment: WrapAlignment.spaceBetween,
              crossAxisAlignment: WrapCrossAlignment.center,
              spacing: 10,
              runSpacing: 8,
              children: [
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(
                      Icons.school_outlined,
                      size: 17,
                      color: PortfolioColors.accentBright,
                    ),
                    const SizedBox(width: 8),
                    Flexible(
                      child: Text(
                        item.period,
                        style: PortfolioTypography.mono(
                          size: 12,
                          color: PortfolioColors.textMuted,
                        ),
                      ),
                    ),
                  ],
                ),
                if (item.highlight != null)
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 9,
                      vertical: 3,
                    ),
                    decoration: BoxDecoration(
                      color: PortfolioColors.accentSoft,
                      borderRadius: BorderRadius.circular(6),
                      border: Border.all(color: PortfolioColors.accentBorder),
                    ),
                    child: Text(
                      item.highlight!,
                      style: PortfolioTypography.mono(
                        size: 11,
                        color: PortfolioColors.accentBright,
                        weight: FontWeight.w600,
                      ),
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          Text(item.degree, style: PortfolioTypography.cardTitle(size: 17.5)),
          const SizedBox(height: 6),
          Text(
            item.institution,
            style: PortfolioTypography.body(
              size: 14,
              color: PortfolioColors.textSecondary,
              height: 1.4,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            item.location,
            style: PortfolioTypography.mono(
              size: 11.5,
              color: PortfolioColors.textMuted,
            ),
          ),
        ],
      ),
    );
  }
}

class _AchievementCard extends StatelessWidget {
  const _AchievementCard({required this.item, required this.onOpenLink});

  final AchievementItem item;
  final ValueChanged<String> onOpenLink;

  @override
  Widget build(BuildContext context) {
    return GlassCard(
      onTap: item.linkUrl != null ? () => onOpenLink(item.linkUrl!) : null,
      padding: const EdgeInsets.all(22),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(
                Icons.emoji_events_outlined,
                size: 17,
                color: PortfolioColors.accentBright,
              ),
              if (item.metric != null) ...[
                const SizedBox(width: 8),
                Text(
                  item.metric!,
                  style: PortfolioTypography.mono(
                    size: 12,
                    color: PortfolioColors.accentBright,
                    weight: FontWeight.w600,
                  ),
                ),
              ],
            ],
          ),
          const SizedBox(height: 12),
          Text(item.title, style: PortfolioTypography.cardTitle(size: 17.5)),
          const SizedBox(height: 6),
          Text(
            item.detail,
            style: PortfolioTypography.body(size: 14, height: 1.55),
          ),
          if (item.linkUrl != null && item.linkLabel != null) ...[
            const SizedBox(height: 14),
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  item.linkLabel!,
                  style: PortfolioTypography.mono(
                    size: 12,
                    color: PortfolioColors.accentBright,
                    weight: FontWeight.w600,
                  ),
                ),
                const SizedBox(width: 6),
                const Icon(
                  Icons.open_in_new_rounded,
                  size: 14,
                  color: PortfolioColors.accentBright,
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }
}
