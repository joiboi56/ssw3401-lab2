import 'package:flutter/material.dart';
import 'package:ssw3401_lab2/base/data/app_info_list.dart';
import 'package:ssw3401_lab2/base/data/app_state.dart';
import 'package:ssw3401_lab2/base/res/styles/app_styles.dart';
import 'package:ssw3401_lab2/base/utils/app_routes.dart';
import 'package:ssw3401_lab2/base/widgets/barcode_view.dart';
import 'package:ssw3401_lab2/base/widgets/section_header.dart';
import 'package:ssw3401_lab2/screens/profile/edit_profile_sheet.dart';

/// Profile: user details, statistics, visitor card, saved mosques,
/// travel preferences and help.
class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: appState,
      builder: (context, _) {
        final visitedCount = appState.visits.where((v) => v.visited).length;

        return Scaffold(
          body: SafeArea(
            child: ListView(
              padding: const EdgeInsets.all(20),
              children: [
                _buildHeader(context),
                const SizedBox(height: 16),
                Row(
                  children: [
                    _stat('Saved', appState.favourites.length),
                    const SizedBox(width: 10),
                    _stat('Upcoming', appState.upcoming.length),
                    const SizedBox(width: 10),
                    _stat('Visited', visitedCount),
                  ],
                ),

                const SectionHeader(title: 'My visitor card'),
                Container(
                  clipBehavior: Clip.antiAlias,
                  decoration: AppStyles.card,
                  child: BarcodeView(data: appState.memberCode, height: 70),
                ),

                const SectionHeader(title: 'Saved mosques'),
                _buildSaved(context),

                const SectionHeader(title: 'Travel preferences'),
                _group([
                  for (final mode in TravelMode.values)
                    ListTile(
                      leading: Icon(mode.icon),
                      title: Text(mode.label),
                      // A tick marks the preferred way to travel.
                      trailing: appState.preferredMode == mode
                          ? const Icon(Icons.check_circle,
                              color: AppStyles.primary)
                          : const Icon(Icons.circle_outlined),
                      onTap: () => appState.setPreferredMode(mode),
                    ),
                  SwitchListTile(
                    secondary: const Icon(Icons.accessible),
                    title: const Text('I use a wheelchair'),
                    value: appState.needsWheelchair,
                    onChanged: appState.setWheelchair,
                  ),
                ]),

                const SectionHeader(title: 'More'),
                _group([
                  ListTile(
                    leading: const Icon(Icons.history),
                    title: const Text('My visits'),
                    trailing: const Icon(Icons.chevron_right),
                    onTap: () =>
                        Navigator.pushNamed(context, AppRoutes.visits),
                  ),
                  // ExpansionTile opens and closes when tapped.
                  const ExpansionTile(
                    leading: Icon(Icons.volunteer_activism),
                    title: Text('Visitor etiquette'),
                    childrenPadding: EdgeInsets.fromLTRB(20, 0, 20, 16),
                    children: [
                      Text(
                        'Dress modestly. Remove your shoes. Keep your phone '
                        'silent. Ask before taking photos of people.',
                        style: AppStyles.body,
                      ),
                    ],
                  ),
                  ListTile(
                    leading: const Icon(Icons.info_outline),
                    title: const Text('About this app'),
                    onTap: () => showAboutDialog(
                      context: context,
                      applicationName: 'Masjid Journey',
                      applicationVersion: '1.0.0',
                      children: const [
                        Text('Helps you find a mosque and choose how to '
                            'get there.'),
                      ],
                    ),
                  ),
                ]),
              ],
            ),
          ),
        );
      },
    );
  }

  /// Green card with the user's initial, name, email and an edit button.
  Widget _buildHeader(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: AppStyles.gradient,
        borderRadius: BorderRadius.circular(26),
      ),
      child: Row(
        children: [
          CircleAvatar(
            radius: 32,
            backgroundColor: AppStyles.gold,
            child: Text(
              appState.name[0].toUpperCase(), // first letter of the name
              style: AppStyles.title.copyWith(color: Colors.white),
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  appState.name,
                  style: AppStyles.heading.copyWith(color: Colors.white),
                ),
                Text(
                  appState.email,
                  style: AppStyles.caption.copyWith(color: Colors.white70),
                ),
              ],
            ),
          ),
          IconButton(
            tooltip: 'Edit profile',
            icon: const Icon(Icons.edit, color: Colors.white),
            onPressed: () => showModalBottomSheet(
              context: context,
              isScrollControlled: true, // allows room for the keyboard
              showDragHandle: true,
              builder: (_) => const EditProfileSheet(),
            ),
          ),
        ],
      ),
    );
  }

  /// One statistic box (a number with a label).
  Widget _stat(String label, int value) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 14),
        decoration: AppStyles.card,
        child: Column(
          children: [
            Text('$value',
                style: AppStyles.title.copyWith(color: AppStyles.primary)),
            Text(label, style: AppStyles.caption),
          ],
        ),
      ),
    );
  }

  /// A white rounded box that holds several list items.
  Widget _group(List<Widget> children) {
    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(20),
      clipBehavior: Clip.antiAlias,
      child: Column(children: children),
    );
  }

  Widget _buildSaved(BuildContext context) {
    if (appState.favourites.isEmpty) {
      return const Text(
        'Tap the heart on a mosque to save it here.',
        style: AppStyles.caption,
      );
    }
    return _group([
      for (final i in appState.favourites)
        ListTile(
          leading: CircleAvatar(
            backgroundImage: AssetImage(masjidList[i].image),
          ),
          title: Text(masjidList[i].name),
          subtitle: Text(masjidList[i].city),
          trailing: IconButton(
            tooltip: 'Get there',
            icon: const Icon(Icons.directions, color: AppStyles.primary),
            onPressed: () => appState.openGetThere(i),
          ),
          onTap: () => Navigator.pushNamed(
            context,
            AppRoutes.masjidDetail,
            arguments: i,
          ),
        ),
    ]);
  }
}
