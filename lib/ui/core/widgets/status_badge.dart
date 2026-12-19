import 'package:flutter/material.dart';
import 'package:portfolio/ui/core/theme.dart';

/// Availability status badge with a gentle pulsing emerald indicator.
class StatusBadge extends StatefulWidget {
  const StatusBadge({super.key, required this.text});

  final String text;

  @override
  State<StatusBadge> createState() => _StatusBadgeState();
}

class _StatusBadgeState extends State<StatusBadge>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1800),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final reduceMotion = MediaQuery.disableAnimationsOf(context);

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
      decoration: BoxDecoration(
        color: PortfolioColors.accentSoft,
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: PortfolioColors.accentBorder),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (reduceMotion)
            Container(
              width: 8,
              height: 8,
              decoration: const BoxDecoration(
                color: PortfolioColors.accentBright,
                shape: BoxShape.circle,
              ),
            )
          else
            AnimatedBuilder(
              animation: _controller,
              builder: (context, _) {
                final t = _controller.value;
                return Container(
                  width: 8,
                  height: 8,
                  decoration: BoxDecoration(
                    color: PortfolioColors.accentBright,
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: PortfolioColors.accentBright.withValues(
                          alpha: 0.35 + 0.45 * t,
                        ),
                        blurRadius: 6 + 6 * t,
                        spreadRadius: 1 * t,
                      ),
                    ],
                  ),
                );
              },
            ),
          const SizedBox(width: 10),
          Flexible(
            child: Text(
              widget.text,
              style: PortfolioTypography.mono(
                size: 12,
                color: PortfolioColors.accentBright,
              ),
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }
}
