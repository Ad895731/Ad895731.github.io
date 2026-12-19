import 'package:flutter/material.dart';
import 'package:portfolio/ui/core/theme.dart';

/// Compact monospace tag chip for stacks and skills.
class TechChip extends StatelessWidget {
  const TechChip({super.key, required this.label, this.highlighted = false});

  final String label;
  final bool highlighted;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: highlighted
            ? PortfolioColors.accentSoft
            : PortfolioColors.chipBg,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: highlighted
              ? PortfolioColors.accentBorder
              : PortfolioColors.border,
        ),
      ),
      child: Text(
        label,
        style: PortfolioTypography.mono(
          size: 11.5,
          color: highlighted
              ? PortfolioColors.accentBright
              : PortfolioColors.textSecondary,
        ),
      ),
    );
  }
}
