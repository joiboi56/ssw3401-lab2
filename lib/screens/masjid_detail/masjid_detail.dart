import 'package:flutter/material.dart';
import 'package:ssw3401_lab2/base/data/app_info_list.dart';
import 'package:ssw3401_lab2/base/data/app_state.dart';
import 'package:ssw3401_lab2/base/res/styles/app_styles.dart';

/// Information about one mosque, with a button to plan the journey there.
class MasjidDetail extends StatelessWidget {
  const MasjidDetail({super.key});

  @override
  Widget build(BuildContext context) {
    // Receive the mosque position that was sent with Navigator.pushNamed.
    final index = ModalRoute.of(context)!.settings.arguments as int;
    final masjid = masjidList[index];

    return Scaffold(
      // "Slivers" are scrolling pieces. They allow the photo to shrink.
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 300,
            pinned: true, // the bar stays visible when scrolling
            backgroundColor: AppStyles.primary,
            foregroundColor: Colors.white,
            // A dark circle so the back arrow is visible on any photo.
            leading: const Padding(
              padding: EdgeInsets.all(6),
              child: CircleAvatar(
                backgroundColor: Colors.black45,
                child: BackButton(color: Colors.white),
              ),
            ),
            flexibleSpace: FlexibleSpaceBar(
              background: Image.asset(masjid.image, fit: BoxFit.cover),
            ),
          ),
          SliverPadding(
            padding: const EdgeInsets.all(20),
            sliver: SliverList.list(
              children: [
                Text(masjid.name, style: AppStyles.title),
                const SizedBox(height: 10),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    Chip(
                      avatar: const Icon(Icons.location_on, size: 18),
                      label: Text(masjid.city),
                    ),
                    Chip(
                      avatar: const Icon(Icons.confirmation_num, size: 18),
                      label: Text(masjid.entry),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                Text(masjid.about, style: AppStyles.body),
                const SizedBox(height: 16),
                _infoBox(Icons.map_outlined, 'Address', masjid.address),
                const SizedBox(height: 12),
                _infoBox(
                  Icons.checkroom,
                  'Visitor etiquette',
                  'Dress modestly, remove your shoes before entering the '
                      'prayer area, and keep quiet during prayers.',
                ),
                const SizedBox(height: 24),
                FilledButton.icon(
                  onPressed: () {
                    appState.openGetThere(index);
                    // Close this page (and any list) to show the tab.
                    Navigator.popUntil(context, (route) => route.isFirst);
                  },
                  icon: const Icon(Icons.directions),
                  label: const Text('How do I get there?'),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  /// A white box with an icon, a title and some text.
  Widget _infoBox(IconData icon, String title, String text) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: AppStyles.card,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: AppStyles.primary),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: AppStyles.subheading),
                const SizedBox(height: 4),
                Text(text, style: AppStyles.body),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
