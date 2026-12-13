import 'package:flutter/material.dart';
import 'package:ssw3401_lab2/base/data/app_state.dart';
import 'package:ssw3401_lab2/base/res/styles/app_styles.dart';
import 'package:ssw3401_lab2/screens/get_there/get_there_screen.dart';
import 'package:ssw3401_lab2/screens/home/home_screen.dart';
import 'package:ssw3401_lab2/screens/profile/profile_screen.dart';
import 'package:ssw3401_lab2/screens/search/search_screen.dart';

/// The main frame of the app: four pages and the bottom navigation bar.
class BottomNavBar extends StatelessWidget {
  const BottomNavBar({super.key});

  @override
  Widget build(BuildContext context) {
    // ListenableBuilder rebuilds this part whenever appState changes.
    return ListenableBuilder(
      listenable: appState,
      builder: (context, _) {
        return Scaffold(
          // IndexedStack keeps all pages alive, so typed text and scroll
          // position are not lost when the user switches tabs.
          body: IndexedStack(
            index: appState.tab,
            children: const [
              HomeScreen(),
              SearchScreen(),
              GetThereScreen(),
              ProfileScreen(),
            ],
          ),
          bottomNavigationBar: NavigationBar(
            selectedIndex: appState.tab,
            onDestinationSelected: appState.goToTab,
            backgroundColor: Colors.white,
            indicatorColor: AppStyles.softGreen,
            destinations: const [
              NavigationDestination(
                icon: Icon(Icons.home_outlined),
                selectedIcon: Icon(Icons.home),
                label: 'Home',
              ),
              NavigationDestination(
                icon: Icon(Icons.search),
                label: 'Search',
              ),
              NavigationDestination(
                icon: Icon(Icons.directions_outlined),
                selectedIcon: Icon(Icons.directions),
                label: 'Get There',
              ),
              NavigationDestination(
                icon: Icon(Icons.person_outline),
                selectedIcon: Icon(Icons.person),
                label: 'Profile',
              ),
            ],
          ),
        );
      },
    );
  }
}
