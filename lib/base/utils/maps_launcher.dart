import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

/// Opens Google Maps or Waze using a normal web link.
/// We do not need an API key or payment account for this.
class MapsLauncher {
  /// Shows directions in Google Maps.
  /// If [origin] is empty, Google Maps starts from the phone's location.
  static Future<void> directions(
    BuildContext context, {
    required String destination,
    required String travelMode, // 'transit', 'driving' or 'walking'
    String origin = '',
  }) {
    // Uri.https safely converts spaces and commas into web-link format.
    final url = Uri.https('www.google.com', '/maps/dir/', {
      'api': '1',
      if (origin.isNotEmpty) 'origin': origin,
      'destination': destination,
      'travelmode': travelMode,
    });
    return _open(context, url);
  }

  /// Starts navigation in Waze (for people who drive).
  static Future<void> waze(BuildContext context, String destination) {
    final url = Uri.https('waze.com', '/ul', {
      'q': destination,
      'navigate': 'yes',
    });
    return _open(context, url);
  }

  static Future<void> _open(BuildContext context, Uri url) async {
    // Keep a reference BEFORE "await", because the screen may close meanwhile.
    final messenger = ScaffoldMessenger.of(context);
    var opened = false;
    try {
      opened = await launchUrl(url, mode: LaunchMode.externalApplication);
    } catch (_) {
      opened = false; // e.g. no browser or map app installed
    }
    if (!opened) {
      messenger.showSnackBar(
        const SnackBar(content: Text('Could not open the map app.')),
      );
    }
  }
}
