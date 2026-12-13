import 'package:flutter/material.dart';
import 'package:ssw3401_lab2/base/data/app_info_list.dart';
import 'package:ssw3401_lab2/base/data/app_state.dart';
import 'package:ssw3401_lab2/base/res/styles/app_styles.dart';
import 'package:ssw3401_lab2/base/utils/app_routes.dart';
import 'package:ssw3401_lab2/base/utils/maps_launcher.dart';
import 'package:ssw3401_lab2/base/widgets/section_header.dart';

/// THE MAIN FEATURE (this replaces the old "Tickets" page).
///
/// The user:  1) chooses a mosque   2) says where they start
///            3) chooses how to travel   4) opens the route or saves the visit
class GetThereScreen extends StatefulWidget {
  const GetThereScreen({super.key});

  @override
  State<GetThereScreen> createState() => _GetThereScreenState();
}

class _GetThereScreenState extends State<GetThereScreen> {
  // A controller reads and changes the text inside a TextField.
  final _originController = TextEditingController();

  // Free the controller's memory when the page is destroyed.
  @override
  void dispose() {
    _originController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: appState,
      builder: (context, _) {
        final masjid = masjidList[appState.selectedMasjid];
        final mode = appState.preferredMode;

        return Scaffold(
          body: SafeArea(
            child: ListView(
              padding: const EdgeInsets.all(20),
              children: [
                const Text('Get there', style: AppStyles.title),
                const Text(
                  'Public transport or your own drive - you choose.',
                  style: AppStyles.caption,
                ),

                // STEP 1: destination
                const SectionHeader(title: '1. Where to?'),
                _buildMasjidPicker(),

                // STEP 2: starting point
                const SectionHeader(title: '2. Starting from'),
                _buildOriginField(),

                // STEP 3: travel method
                const SectionHeader(title: '3. How will you travel?'),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    for (final option in TravelMode.values)
                      ChoiceChip(
                        avatar: Icon(option.icon, size: 18),
                        label: Text(option.label),
                        selected: option == mode,
                        showCheckmark: false,
                        onSelected: (_) => appState.setPreferredMode(option),
                      ),
                  ],
                ),

                // Extra information that depends on the chosen method.
                const SizedBox(height: 16),
                _buildModeInfo(masjid, mode),

                if (appState.needsWheelchair) ...[
                  const SizedBox(height: 12),
                  const Text(
                    'Wheelchair user: please confirm ramp and lift access '
                    'with the mosque and transport operator before you go.',
                    style: AppStyles.caption,
                  ),
                ],

                // STEP 4: actions
                const SizedBox(height: 20),
                FilledButton.icon(
                  onPressed: () => MapsLauncher.directions(
                    context,
                    origin: _originController.text.trim(),
                    destination: masjid.mapsQuery,
                    travelMode: mode.mapsValue,
                  ),
                  icon: const Icon(Icons.map),
                  label: const Text('Show route in Google Maps'),
                ),
                if (mode == TravelMode.drive) ...[
                  const SizedBox(height: 10),
                  OutlinedButton.icon(
                    onPressed: () =>
                        MapsLauncher.waze(context, masjid.mapsQuery),
                    icon: const Icon(Icons.navigation),
                    label: const Text('Navigate with Waze'),
                  ),
                ],
                const SizedBox(height: 10),
                OutlinedButton.icon(
                  onPressed: () => _planVisit(mode),
                  icon: const Icon(Icons.event_available),
                  label: const Text('Plan this visit'),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  /// Small photo buttons to choose the destination.
  Widget _buildMasjidPicker() {
    return SizedBox(
      height: 110,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: masjidList.length,
        separatorBuilder: (_, _) => const SizedBox(width: 12),
        itemBuilder: (context, i) {
          final selected = i == appState.selectedMasjid;
          return GestureDetector(
            onTap: () => appState.selectMasjid(i),
            child: SizedBox(
              width: 92,
              child: Column(
                children: [
                  // AnimatedContainer smoothly animates the gold border.
                  AnimatedContainer(
                    duration: const Duration(milliseconds: 250),
                    padding: const EdgeInsets.all(3),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(
                        width: 3,
                        color: selected ? AppStyles.gold : Colors.transparent,
                      ),
                    ),
                    child: CircleAvatar(
                      radius: 30,
                      backgroundImage: AssetImage(masjidList[i].image),
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    masjidList[i].name.replaceFirst('Masjid ', ''),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: selected ? AppStyles.subheading : AppStyles.caption,
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  /// Text box for the starting place. Empty means "use my location".
  Widget _buildOriginField() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TextField(
          controller: _originController,
          decoration: InputDecoration(
            hintText: 'My current location',
            prefixIcon: const Icon(Icons.my_location),
            suffixIcon: IconButton(
              icon: const Icon(Icons.clear),
              onPressed: _originController.clear,
            ),
          ),
        ),
        // Shortcut shown only if a home address was saved in Profile.
        if (appState.homeAddress.isNotEmpty)
          TextButton.icon(
            onPressed: () => _originController.text = appState.homeAddress,
            icon: const Icon(Icons.home),
            label: const Text('Use my home address'),
          ),
      ],
    );
  }

  /// Public transport shows a step-by-step list; the others show a tip.
  Widget _buildModeInfo(Masjid masjid, TravelMode mode) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: AppStyles.card,
      // A "switch expression" picks one widget for each travel method.
      child: switch (mode) {
        TravelMode.transit => Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Public transport to ${masjid.name}',
                style: AppStyles.subheading,
              ),
              const SizedBox(height: 12),
              for (final step in masjid.transit) _buildStep(step),
              const Text(
                'Times and fares change. Google Maps shows the latest route.',
                style: AppStyles.caption,
              ),
            ],
          ),
        TravelMode.drive => Text(masjid.driveTip, style: AppStyles.body),
        TravelMode.walk => const Text(
            'Walking is best if you are already nearby. Google Maps will show '
            'the distance and walking time.',
            style: AppStyles.body,
          ),
      },
    );
  }

  Widget _buildStep(TransitStep step) {
    // Choose an icon that matches the type of transport.
    final icon = switch (step.type) {
      TransitType.train => Icons.train,
      TransitType.bus => Icons.directions_bus,
      TransitType.taxi => Icons.local_taxi,
      TransitType.walk => Icons.directions_walk,
    };

    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CircleAvatar(
            radius: 18,
            backgroundColor: AppStyles.softGreen,
            child: Icon(icon, size: 20, color: AppStyles.primary),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(step.title, style: AppStyles.subheading),
                Text(step.detail, style: AppStyles.caption),
              ],
            ),
          ),
        ],
      ),
    );
  }

  /// Asks for a date and time, then saves the visit and shows its pass.
  /// "async / await" means: wait for the user's answer before continuing.
  Future<void> _planVisit(TravelMode mode) async {
    final masjidIndex = appState.selectedMasjid;
    final now = DateTime.now();

    final date = await showDatePicker(
      context: context,
      initialDate: now,
      firstDate: now,
      lastDate: now.add(const Duration(days: 365)),
    );
    // "mounted" checks that this page still exists after waiting.
    if (date == null || !mounted) return;

    final time = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.fromDateTime(now),
    );
    if (time == null || !mounted) return;

    final visit = appState.addVisit(
      masjidIndex,
      DateTime(date.year, date.month, date.day, time.hour, time.minute),
      mode,
    );
    Navigator.pushNamed(context, AppRoutes.visitPass, arguments: visit);
  }
}
