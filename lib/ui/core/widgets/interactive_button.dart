import 'package:flutter/material.dart';
import 'package:portfolio/ui/core/theme.dart';

enum PortfolioButtonVariant { primary, secondary, subtle }

/// Hover-aware button styled for the dark minimal engineer system.
class PortfolioButton extends StatefulWidget {
  const PortfolioButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.icon,
    this.trailingIcon,
    this.variant = PortfolioButtonVariant.primary,
    this.padding = const EdgeInsets.symmetric(horizontal: 20, vertical: 13),
  });

  final String label;
  final VoidCallback onPressed;
  final IconData? icon;
  final IconData? trailingIcon;
  final PortfolioButtonVariant variant;
  final EdgeInsetsGeometry padding;

  @override
  State<PortfolioButton> createState() => _PortfolioButtonState();
}

class _PortfolioButtonState extends State<PortfolioButton> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final (bg, border, fg) = switch (widget.variant) {
      PortfolioButtonVariant.primary => (
        _hovered ? PortfolioColors.accentBright : PortfolioColors.accent,
        Colors.transparent,
        const Color(0xFF04140E),
      ),
      PortfolioButtonVariant.secondary => (
        _hovered ? PortfolioColors.surfaceElevated : PortfolioColors.surface,
        _hovered ? PortfolioColors.accentBorder : PortfolioColors.borderStrong,
        PortfolioColors.textPrimary,
      ),
      PortfolioButtonVariant.subtle => (
        _hovered ? PortfolioColors.accentSoft : Colors.transparent,
        _hovered ? PortfolioColors.accentBorder : PortfolioColors.border,
        _hovered ? PortfolioColors.accentBright : PortfolioColors.textSecondary,
      ),
    };

    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: GestureDetector(
        onTap: widget.onPressed,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 160),
          curve: Curves.easeOutCubic,
          padding: widget.padding,
          decoration: BoxDecoration(
            color: bg,
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: border),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (widget.icon != null) ...[
                Icon(widget.icon, size: 17, color: fg),
                const SizedBox(width: 8),
              ],
              Flexible(
                child: Text(
                  widget.label,
                  style: PortfolioTypography.body(
                    size: 14,
                    color: fg,
                    weight: FontWeight.w600,
                    height: 1.1,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              if (widget.trailingIcon != null) ...[
                const SizedBox(width: 6),
                Icon(widget.trailingIcon, size: 16, color: fg),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
