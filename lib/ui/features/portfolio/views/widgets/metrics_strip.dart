import 'package:flutter/material.dart';
import 'package:portfolio/domain/models/portfolio_models.dart';
import 'package:portfolio/ui/core/theme.dart';

/// Hairline-separated proof strip highlighting verifiable engineering metrics.
class MetricsStrip extends StatelessWidget {
  const MetricsStrip({super.key, required this.metrics});

  final List<MetricHighlight> metrics;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.maxWidth;
        final isFourCol = width >= 820;

        return Container(
          decoration: BoxDecoration(
            color: PortfolioColors.surface,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: PortfolioColors.border),
          ),
          child: isFourCol
              ? IntrinsicHeight(
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      for (var i = 0; i < metrics.length; i++) ...[
                        Expanded(child: _MetricTile(metric: metrics[i])),
                        if (i < metrics.length - 1)
                          const VerticalDivider(
                            width: 1,
                            color: PortfolioColors.border,
                          ),
                      ],
                    ],
                  ),
                )
              : Column(
                  children: [
                    for (var row = 0; row < metrics.length; row += 2) ...[
                      if (row > 0)
                        const Divider(height: 1, color: PortfolioColors.border),
                      IntrinsicHeight(
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            Expanded(child: _MetricTile(metric: metrics[row])),
                            if (row + 1 < metrics.length) ...[
                              const VerticalDivider(
                                width: 1,
                                color: PortfolioColors.border,
                              ),
                              Expanded(
                                child: _MetricTile(metric: metrics[row + 1]),
                              ),
                            ],
                          ],
                        ),
                      ),
                    ],
                  ],
                ),
        );
      },
    );
  }
}

class _MetricTile extends StatelessWidget {
  const _MetricTile({required this.metric});

  final MetricHighlight metric;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 22),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            metric.value,
            style: PortfolioTypography.mono(
              size: 28,
              color: PortfolioColors.textPrimary,
              weight: FontWeight.w700,
              letterSpacing: -1.0,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            metric.label,
            style: PortfolioTypography.body(
              size: 13.5,
              color: PortfolioColors.accentBright,
              weight: FontWeight.w600,
              height: 1.25,
            ),
          ),
          const SizedBox(height: 3),
          Text(
            metric.detail,
            style: PortfolioTypography.body(
              size: 12.5,
              color: PortfolioColors.textMuted,
              height: 1.4,
            ),
          ),
        ],
      ),
    );
  }
}
