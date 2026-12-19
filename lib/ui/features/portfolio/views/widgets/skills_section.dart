import 'package:flutter/material.dart';
import 'package:portfolio/domain/models/portfolio_models.dart';
import 'package:portfolio/ui/core/theme.dart';
import 'package:portfolio/ui/core/widgets/glass_card.dart';
import 'package:portfolio/ui/core/widgets/section_header.dart';
import 'package:portfolio/ui/core/widgets/tech_chip.dart';

/// Adaptive 1/2/3-column matrix of technical skills and fundamentals.
class SkillsSection extends StatelessWidget {
  const SkillsSection({
    super.key,
    required this.categories,
    required this.compact,
  });

  final List<SkillCategory> categories;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionHeader(
          indexCode: PortfolioSection.skills.indexCode,
          eyebrow: 'Technical Stack',
          title: 'Tools I reach for to ship.',
          subtitle:
              'Focused on strongly typed backends, cross-platform Flutter UIs, '
              'relational databases, and grounded ML workflows.',
          compact: compact,
        ),
        const SizedBox(height: 32),
        LayoutBuilder(
          builder: (context, constraints) {
            final width = constraints.maxWidth;
            final columns = width >= 900
                ? 3
                : width >= 560
                ? 2
                : 1;
            const spacing = 16.0;
            final cardWidth = (width - spacing * (columns - 1)) / columns;

            return Wrap(
              spacing: spacing,
              runSpacing: spacing,
              children: [
                for (final category in categories)
                  SizedBox(
                    width: cardWidth,
                    child: GlassCard(
                      padding: const EdgeInsets.all(22),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Text(
                                category.code,
                                style: PortfolioTypography.mono(
                                  size: 11.5,
                                  color: PortfolioColors.accentBright,
                                  weight: FontWeight.w600,
                                ),
                              ),
                              const SizedBox(width: 10),
                              Expanded(
                                child: Text(
                                  category.name,
                                  style: PortfolioTypography.cardTitle(
                                    size: 16.5,
                                  ),
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 16),
                          Wrap(
                            spacing: 7,
                            runSpacing: 7,
                            children: [
                              for (final skill in category.skills)
                                TechChip(label: skill),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
              ],
            );
          },
        ),
      ],
    );
  }
}
