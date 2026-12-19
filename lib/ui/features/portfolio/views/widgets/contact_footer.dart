import 'package:flutter/material.dart';
import 'package:portfolio/domain/models/portfolio_models.dart';
import 'package:portfolio/ui/core/theme.dart';
import 'package:portfolio/ui/core/widgets/interactive_button.dart';

/// Closing call-to-action panel and minimal engineer footer.
class ContactFooter extends StatelessWidget {
  const ContactFooter({
    super.key,
    required this.data,
    required this.emailCopied,
    required this.secondaryEmailCopied,
    required this.onCopyEmail,
    required this.onCopySecondaryEmail,
    required this.onOpenSocial,
    required this.onScrollToTop,
    required this.compact,
  });

  final PortfolioData data;
  final bool emailCopied;
  final bool secondaryEmailCopied;
  final VoidCallback onCopyEmail;
  final VoidCallback onCopySecondaryEmail;
  final ValueChanged<SocialLink> onOpenSocial;
  final VoidCallback onScrollToTop;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Container(
          padding: EdgeInsets.symmetric(
            horizontal: compact ? 24 : 44,
            vertical: compact ? 36 : 52,
          ),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: PortfolioColors.accentBorder),
            gradient: const LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [Color(0xFF0E1714), PortfolioColors.surface],
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                '${PortfolioSection.contact.indexCode} / GET IN TOUCH',
                style: PortfolioTypography.mono(
                  size: 12,
                  color: PortfolioColors.accentBright,
                  letterSpacing: 1.4,
                ),
              ),
              const SizedBox(height: 14),
              Text(
                'Let’s build something reliable.',
                style: PortfolioTypography.sectionTitle(compact),
              ),
              const SizedBox(height: 12),
              ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 560),
                child: Text(
                  'Looking for software engineering internship roles across '
                  'backend, full-stack, Flutter, or applied ML. Reach out '
                  'directly or explore my repositories below.',
                  style: PortfolioTypography.body(size: compact ? 15 : 16),
                ),
              ),
              const SizedBox(height: 28),
              Wrap(
                spacing: 12,
                runSpacing: 12,
                children: [
                  PortfolioButton(
                    label: emailCopied ? 'Copied!' : data.email,
                    icon: emailCopied
                        ? Icons.check_rounded
                        : Icons.mail_outline_rounded,
                    onPressed: onCopyEmail,
                  ),
                  for (final link in data.socialLinks)
                    if (link.label != 'Email')
                      PortfolioButton(
                        label: link.label,
                        icon: Icons.open_in_new_rounded,
                        variant: PortfolioButtonVariant.secondary,
                        onPressed: () => onOpenSocial(link),
                      ),
                ],
              ),
              if (data.secondaryEmail != null) ...[
                const SizedBox(height: 16),
                MouseRegion(
                  cursor: SystemMouseCursors.click,
                  child: GestureDetector(
                    onTap: onCopySecondaryEmail,
                    child: Wrap(
                      crossAxisAlignment: WrapCrossAlignment.center,
                      spacing: 8,
                      runSpacing: 4,
                      children: [
                        Icon(
                          secondaryEmailCopied
                              ? Icons.check_rounded
                              : Icons.alternate_email_rounded,
                          size: 14,
                          color: secondaryEmailCopied
                              ? PortfolioColors.accentBright
                              : PortfolioColors.textMuted,
                        ),
                        Text(
                          secondaryEmailCopied
                              ? 'Copied ${data.secondaryEmail}'
                              : 'Optional (academic): ${data.secondaryEmail}',
                          style: PortfolioTypography.mono(
                            size: 12,
                            color: secondaryEmailCopied
                                ? PortfolioColors.accentBright
                                : PortfolioColors.textSecondary,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
              if (data.isEmailPlaceholder || data.isLinkedInPlaceholder) ...[
                const SizedBox(height: 18),
                Text(
                  'Note: Replace placeholder email / LinkedIn in '
                  'lib/data/repositories/portfolio_repository.dart before publishing.',
                  style: PortfolioTypography.mono(
                    size: 11.5,
                    color: PortfolioColors.textMuted,
                  ),
                ),
              ],
            ],
          ),
        ),
        const SizedBox(height: 44),
        const Divider(color: PortfolioColors.border, height: 1),
        const SizedBox(height: 24),
        Wrap(
          alignment: WrapAlignment.spaceBetween,
          crossAxisAlignment: WrapCrossAlignment.center,
          spacing: 16,
          runSpacing: 12,
          children: [
            Text(
              '© 2026 ${data.name} · Built with Flutter Web',
              style: PortfolioTypography.mono(
                size: 12,
                color: PortfolioColors.textMuted,
              ),
            ),
            MouseRegion(
              cursor: SystemMouseCursors.click,
              child: GestureDetector(
                onTap: onScrollToTop,
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      'Back to top',
                      style: PortfolioTypography.mono(
                        size: 12,
                        color: PortfolioColors.textSecondary,
                      ),
                    ),
                    const SizedBox(width: 6),
                    const Icon(
                      Icons.arrow_upward_rounded,
                      size: 14,
                      color: PortfolioColors.accentBright,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
