import 'package:flutter/material.dart';

/// The ways a user can travel. Each one has a label, an icon and the word
/// that Google Maps understands.
enum TravelMode {
  transit('Public transport', Icons.directions_transit, 'transit'),
  drive('Drive', Icons.directions_car, 'driving'),
  walk('Walk', Icons.directions_walk, 'walking');

  final String label;
  final IconData icon;
  final String mapsValue;

  const TravelMode(this.label, this.icon, this.mapsValue);
}

/// One visit that the user has planned.
class Visit {
  final String code; // shown as the barcode on the visit pass
  final int masjidIndex;
  final DateTime date;
  final TravelMode mode;
  bool visited;

  Visit({
    required this.code,
    required this.masjidIndex,
    required this.date,
    required this.mode,
    this.visited = false,
  });
}

/// The app's shared "memory".
///
/// It extends ChangeNotifier: when data changes we call notifyListeners(),
/// and every screen that is listening (using ListenableBuilder) redraws.
///
/// Note: the data is kept only while the app is running.
class AppState extends ChangeNotifier {
  // ---------- Profile ----------
  String name = 'Guest User';
  String email = 'guest@example.com';
  String homeAddress = '';
  TravelMode preferredMode = TravelMode.transit;
  bool needsWheelchair = false;
  final String memberCode = 'MJ-USER-001';

  // ---------- Activity ----------
  // A Set cannot hold the same item twice, which suits "favourites".
  final Set<int> favourites = {};
  final List<Visit> visits = [];
  int _nextVisitNumber = 1001;

  // ---------- Navigation ----------
  int tab = 0; // which bottom tab is showing
  int selectedMasjid = 0; // mosque chosen on the "Get There" tab

  void goToTab(int index) {
    tab = index;
    notifyListeners();
  }

  /// Picks a mosque and jumps to the "Get There" tab.
  void openGetThere(int masjidIndex) {
    selectedMasjid = masjidIndex;
    goToTab(2);
  }

  void selectMasjid(int index) {
    selectedMasjid = index;
    notifyListeners();
  }

  void toggleFavourite(int index) {
    // remove() returns false if the item was not there, so then we add it.
    if (!favourites.remove(index)) favourites.add(index);
    notifyListeners();
  }

  Visit addVisit(int masjidIndex, DateTime date, TravelMode mode) {
    final visit = Visit(
      code: 'MJ-${_nextVisitNumber++}',
      masjidIndex: masjidIndex,
      date: date,
      mode: mode,
    );
    visits.add(visit);
    visits.sort((a, b) => a.date.compareTo(b.date)); // earliest first
    notifyListeners();
    return visit;
  }

  void markVisited(Visit visit) {
    visit.visited = true;
    notifyListeners();
  }

  void removeVisit(Visit visit) {
    visits.remove(visit);
    notifyListeners();
  }

  void updateProfile({
    required String newName,
    required String newEmail,
    required String newHome,
  }) {
    name = newName;
    email = newEmail;
    homeAddress = newHome;
    notifyListeners();
  }

  void setPreferredMode(TravelMode mode) {
    preferredMode = mode;
    notifyListeners();
  }

  void setWheelchair(bool value) {
    needsWheelchair = value;
    notifyListeners();
  }

  /// Visits that have not happened yet.
  List<Visit> get upcoming => visits.where((v) => !v.visited).toList();
}

/// One single AppState object shared by the whole app.
final AppState appState = AppState();
