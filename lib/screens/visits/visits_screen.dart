import 'package:flutter/material.dart';
import 'package:ssw3401_lab2/base/data/app_state.dart';
import 'package:ssw3401_lab2/base/res/styles/app_styles.dart';
import 'package:ssw3401_lab2/base/widgets/visit_card.dart';

/// Two tabs: upcoming visits and visits already made.
class VisitsScreen extends StatelessWidget {
  const VisitsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // DefaultTabController connects the TabBar with the TabBarView.
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('My visits'),
          bottom: const TabBar(
            tabs: [Tab(text: 'Upcoming'), Tab(text: 'Visited')],
          ),
        ),
        body: ListenableBuilder(
          listenable: appState,
          builder: (context, _) => TabBarView(
            children: [
              _buildList(appState.upcoming, 'No upcoming visits.'),
              _buildList(
                appState.visits.where((v) => v.visited).toList(),
                'No completed visits yet.',
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildList(List<Visit> items, String emptyMessage) {
    if (items.isEmpty) {
      return Center(child: Text(emptyMessage, style: AppStyles.caption));
    }
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [for (final v in items) VisitCard(visit: v)],
    );
  }
}
