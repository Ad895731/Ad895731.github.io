import 'package:flutter/material.dart';
import 'package:portfolio/ui/core/theme.dart';

/// Hairline-bordered obsidian card with hover border highlight and lift.
class GlassCard extends StatefulWidget {
  const GlassCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(24),
    this.onTap,
    this.borderRadius = 16,
    this.highlightAccent = false,
  });

  final Widget child;
  final EdgeInsetsGeometry padding;
  final VoidCallback? onTap;
  final double borderRadius;
  final bool highlightAccent;

  @override
  State<GlassCard> createState() => _GlassCardState();
}

class _GlassCardState extends State<GlassCard> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final interactive = widget.onTap != null;
    final activeBorder = widget.highlightAccent || (_hovered && interactive)
        ? PortfolioColors.accentBorder
        : _hovered
        ? PortfolioColors.borderStrong
        : PortfolioColors.border;

    final cardContent = AnimatedContainer(
      duration: const Duration(milliseconds: 180),
      curve: Curves.easeOutCubic,
      padding: widget.padding,
      decoration: BoxDecoration(
        color: _hovered
            ? PortfolioColors.surfaceElevated
            : PortfolioColors.surface,
        borderRadius: BorderRadius.circular(widget.borderRadius),
        border: Border.all(color: activeBorder),
        boxShadow: _hovered && interactive
            ? const [
                BoxShadow(
                  color: Color(0x1810B981),
                  blurRadius: 28,
                  offset: Offset(0, 10),
                ),
              ]
            : const [],
      ),
      child: widget.child,
    );

    return MouseRegion(
      cursor: interactive ? SystemMouseCursors.click : MouseCursor.defer,
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: interactive
          ? GestureDetector(onTap: widget.onTap, child: cardContent)
          : cardContent,
    );
  }
}
