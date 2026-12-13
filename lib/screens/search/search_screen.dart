import 'package:flutter/material.dart';
import 'package:ssw3401_lab2/base/data/app_info_list.dart';
import 'package:ssw3401_lab2/base/res/styles/app_styles.dart';
import 'package:ssw3401_lab2/base/widgets/masjid_card.dart';

/// Search mosques by name or city. The list filters while the user types.
/// It is a StatefulWidget because what it shows changes on this page.
class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  String _query = ''; // what the user typed

  @override
  Widget build(BuildContext context) {
    // Keep the positions of mosques whose name or city contains the text.
    final text = _query.trim().toLowerCase();
    final results = <int>[
      for (var i = 0; i < masjidList.length; i++)
        if (masjidList[i].name.toLowerCase().contains(text) ||
            masjidList[i].city.toLowerCase().contains(text))
          i,
    ];

    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            const Text('Find your mosque', style: AppStyles.title),
            const SizedBox(height: 16),
            TextField(
              // setState() tells Flutter to redraw with the new value.
              onChanged: (value) => setState(() => _query = value),
              decoration: const InputDecoration(
                hintText: 'e.g. Negara or Shah Alam',
                prefixIcon: Icon(Icons.search),
              ),
            ),
            const SizedBox(height: 20),
            if (results.isEmpty)
              const Padding(
                padding: EdgeInsets.all(30),
                child: Text(
                  'No mosque matches your search.',
                  textAlign: TextAlign.center,
                  style: AppStyles.caption,
                ),
              ),
            for (final i in results)
              Padding(
                // The key helps Flutter track each card while filtering.
                key: ValueKey(i),
                padding: const EdgeInsets.only(bottom: 16),
                child: MasjidCard(index: i, height: 180),
              ),
          ],
        ),
      ),
    );
  }
}
