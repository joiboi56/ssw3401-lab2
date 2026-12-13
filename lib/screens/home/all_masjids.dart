import 'package:flutter/material.dart';
import 'package:ssw3401_lab2/base/data/app_info_list.dart';
import 'package:ssw3401_lab2/base/widgets/masjid_card.dart';

/// A scrollable list of every mosque.
class AllMasjids extends StatelessWidget {
  const AllMasjids({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('All mosques')),
      // ListView.builder only builds the cards that are visible on screen.
      body: ListView.builder(
        padding: const EdgeInsets.all(20),
        itemCount: masjidList.length,
        itemBuilder: (context, index) => Padding(
          padding: const EdgeInsets.only(bottom: 16),
          child: MasjidCard(index: index, height: 210),
        ),
      ),
    );
  }
}
