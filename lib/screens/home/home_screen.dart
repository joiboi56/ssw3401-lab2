import 'package:flutter/material.dart';
import 'package:ssw3401_lab2/base/data/app_info_list.dart';
import 'package:ssw3401_lab2/base/data/app_state.dart';
import 'package:ssw3401_lab2/base/res/styles/app_styles.dart';
import 'package:ssw3401_lab2/base/utils/app_routes.dart';
import 'package:ssw3401_lab2/base/widgets/masjid_card.dart';
import 'package:ssw3401_lab2/base/widgets/section_header.dart';
import 'package:ssw3401_lab2/base/widgets/visit_card.dart';

/// First page: greeting, search shortcut, quick actions, mosques and visits.
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  /// Chooses a greeting based on the phone's clock.
  String get _greeting {
    final hour = DateTime.now().hour;
    if (hour < 12) return 'Good morning';
    if (hour < 18) return 'Good afternoon';
    return 'Good evening';
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: appState,
      builder: (context, _) {
        return Scaffold(
          // SafeArea keeps content below the phone's status bar and camera.
          body: SafeArea(
            child: ListView(
              padding: const EdgeInsets.all(20),
              children: [
                _buildHeader(),
                const SectionHeader(title: 'How will you travel?'),
                _buildQuickActions(),
                SectionHeader(
                  title: 'Explore mosques',
                  action: 'View all',
                  onTap: () =>
                      Navigator.pushNamed(context, AppRoutes.allMasjids),
                ),
                // A horizontal list that the user can swipe sideways.
                SizedBox(
                  height: 240,
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    clipBehavior: Clip.none, // so shadows are not cut off
                    itemCount: masjidList.length,
                    separatorBuilder: (_, _) => const SizedBox(width: 14),
                    itemBuilder: (_, i) =>
                        MasjidCard(index: i, width: 230, height: 240),
                  ),
                ),
                SectionHeader(
                  title: 'Upcoming visits',
                  action: 'View all',
                  onTap: () => Navigator.pushNamed(context, AppRoutes.visits),
                ),
                if (appState.upcoming.isEmpty)
                  _buildEmptyVisits()
                else
                  // take(2) shows only the two nearest visits.
                  ...appState.upcoming.take(2).map((v) => VisitCard(visit: v)),
              ],
            ),
          ),
        );
      },
    );
  }

  /// Green banner with the greeting and a search shortcut.
  Widget _buildHeader() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: AppStyles.gradient,
        borderRadius: BorderRadius.circular(26),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '$_greeting, ${appState.name}',
            style: AppStyles.body.copyWith(color: AppStyles.gold),
          ),
          const SizedBox(height: 6),
          Text(
            'Which masjid today?',
            style: AppStyles.title.copyWith(color: Colors.white),
          ),
          const SizedBox(height: 18),
          // Looks like a search box. Tapping it opens the Search tab.
          Material(
            color: Colors.white,
            borderRadius: BorderRadius.circular(14),
            child: InkWell(
              borderRadius: BorderRadius.circular(14),
              onTap: () => appState.goToTab(1),
              child: const Padding(
                padding: EdgeInsets.all(14),
                child: Row(
                  children: [
                    Icon(Icons.search, color: AppStyles.primary),
                    SizedBox(width: 10),
                    Text('Search by name or city', style: AppStyles.caption),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// Three buttons, one for each way of travelling.
  Widget _buildQuickActions() {
    return Row(
      children: [
        for (final mode in TravelMode.values)
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 4),
              child: Material(
                color: Colors.white,
                borderRadius: BorderRadius.circular(18),
                child: InkWell(
                  borderRadius: BorderRadius.circular(18),
                  onTap: () {
                    appState.setPreferredMode(mode);
                    appState.goToTab(2); // open "Get There"
                  },
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                        vertical: 14, horizontal: 4),
                    child: Column(
                      children: [
                        Icon(mode.icon, color: AppStyles.primary, size: 28),
                        const SizedBox(height: 8),
                        Text(
                          mode.label,
                          textAlign: TextAlign.center,
                          maxLines: 2,
                          style: AppStyles.caption,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
      ],
    );
  }

  /// Shown when the user has not planned anything yet.
  Widget _buildEmptyVisits() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: AppStyles.card,
      child: const Text(
        'No visits planned yet. Choose a mosque in "Get There" and tap '
        '"Plan this visit".',
        textAlign: TextAlign.center,
        style: AppStyles.caption,
      ),
    );
  }
}
