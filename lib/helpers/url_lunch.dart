import 'dart:io' show Platform;

import 'package:url_launcher/url_launcher.dart';

Future<void> urlLuncher(String url) async {
  final Uri uri = Uri.parse(url);
  if (Platform.isIOS) {
    await launchUrl(uri, mode: LaunchMode.inAppBrowserView);
  } else  {
    await launchUrl(uri, mode: LaunchMode.inAppBrowserView);
  }
}
