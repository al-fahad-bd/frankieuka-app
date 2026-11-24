import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:url_launcher/url_launcher.dart';

import '../constants/app_links.dart';

/// Opens Contact Support / Privacy Policy for both client and professional
/// screens.
class SupportLinks {
  SupportLinks._();

  /// Opens the mail app addressed to support. If no mail app is available,
  /// copies the address and tells the user.
  static Future<void> contactSupport() async {
    const email = AppLinks.supportEmail;
    if (email.isEmpty) {
      _notAvailable('Contact Support');
      return;
    }

    final uri = Uri(
      scheme: 'mailto',
      path: email,
      query: 'subject=${Uri.encodeComponent('Lavishly support request')}',
    );

    try {
      if (await launchUrl(uri)) return;
    } catch (_) {}

    await Clipboard.setData(const ClipboardData(text: email));
    Get.snackbar(
      'Contact Support',
      'No email app found. Our address $email has been copied.',
      snackPosition: SnackPosition.BOTTOM,
    );
  }

  /// Opens the Privacy Policy inside the app (in-app browser).
  static Future<void> openPrivacyPolicy() async {
    const url = AppLinks.privacyPolicyUrl;
    if (url.isEmpty) {
      _notAvailable('Privacy Policy');
      return;
    }

    final uri = Uri.parse(url);
    try {
      if (await launchUrl(uri, mode: LaunchMode.inAppBrowserView)) return;
      if (await launchUrl(uri, mode: LaunchMode.externalApplication)) return;
    } catch (_) {}

    Get.snackbar(
      'Privacy Policy',
      'Could not open the page. Please try again later.',
      snackPosition: SnackPosition.BOTTOM,
    );
  }

  static void _notAvailable(String title) {
    Get.snackbar(
      title,
      'Not available yet. Please try again later.',
      snackPosition: SnackPosition.BOTTOM,
    );
  }
}
