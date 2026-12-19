import 'package:flutter/services.dart';
import 'package:url_launcher/url_launcher.dart';

/// Stateless wrapper around external link launching and clipboard actions.
class ExternalLinkService {
  const ExternalLinkService();

  Future<bool> openUrl(String rawUrl) async {
    final uri = Uri.tryParse(rawUrl);
    if (uri == null) return false;
    return launchUrl(
      uri,
      mode: LaunchMode.externalApplication,
      webOnlyWindowName: '_blank',
    );
  }

  Future<void> copyText(String text) {
    return Clipboard.setData(ClipboardData(text: text));
  }
}
