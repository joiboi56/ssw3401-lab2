import 'package:flutter/material.dart';
import 'package:ssw3401_lab2/base/data/app_info_list.dart';
import 'package:ssw3401_lab2/base/data/app_state.dart';
import 'package:ssw3401_lab2/base/res/styles/app_styles.dart';
import 'package:ssw3401_lab2/base/utils/date_format.dart';
import 'package:ssw3401_lab2/base/utils/maps_launcher.dart';
import 'package:ssw3401_lab2/base/widgets/barcode_view.dart';

/// A personal reminder pass for one planned visit, with a barcode.
class VisitPassScreen extends StatelessWidget {
  const VisitPassScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final visit = ModalRoute.of(context)!.settings.arguments as Visit;
    final masjid = masjidList[visit.masjidIndex];

    return Scaffold(
      appBar: AppBar(title: const Text('Visit pass')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Container(
            clipBehavior: Clip.antiAlias,
            decoration: AppStyles.card,
            child: Column(
              children: [
                // Top part: green with the mosque name
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(20),
                  decoration:
                      const BoxDecoration(gradient: AppStyles.gradient),
                  child: Column(
                    children: [
                      const Icon(Icons.mosque, color: AppStyles.gold, size: 36),
                      const SizedBox(height: 8),
                      Text(
                        masjid.name,
                        style: AppStyles.title.copyWith(color: Colors.white),
                      ),
                      Text(
                        masjid.city,
                        style: AppStyles.body.copyWith(color: Colors.white70),
                      ),
                    ],
                  ),
                ),
                // Middle part: details
                Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    children: [
                      _row('Visitor', appState.name),
                      _row('When', formatDate(visit.date)),
                      _row('Travel by', visit.mode.label),
                    ],
                  ),
                ),
                const Divider(height: 1),
                // Bottom part: the real barcode
                BarcodeView(data: visit.code),
              ],
            ),
          ),
          const SizedBox(height: 10),
          const Text(
            'For your own reference. This is not an official entry ticket.',
            textAlign: TextAlign.center,
            style: AppStyles.caption,
          ),
          const SizedBox(height: 20),
          FilledButton.icon(
            onPressed: () => MapsLauncher.directions(
              context,
              destination: masjid.mapsQuery,
              travelMode: visit.mode.mapsValue,
            ),
            icon: const Icon(Icons.directions),
            label: const Text('Start journey'),
          ),
          const SizedBox(height: 10),
          if (!visit.visited)
            OutlinedButton(
              onPressed: () {
                appState.markVisited(visit);
                Navigator.pop(context);
              },
              child: const Text('Mark as visited'),
            ),
          TextButton(
            onPressed: () {
              appState.removeVisit(visit);
              Navigator.pop(context);
            },
            child: const Text(
              'Delete visit',
              style: TextStyle(color: Colors.red),
            ),
          ),
        ],
      ),
    );
  }

  /// One "label ........ value" line.
  Widget _row(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: AppStyles.caption),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              value,
              textAlign: TextAlign.end,
              style: AppStyles.subheading,
            ),
          ),
        ],
      ),
    );
  }
}
