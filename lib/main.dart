// =============================================================
// main.dart - the starting point of the app.
//
// HOW THE PROJECT IS ORGANISED (useful for your presentation):
//   base/res      -> colours, text styles and image paths
//   base/data     -> mosque information and the app's "memory"
//   base/utils    -> helpers (route names, opening maps)
//   base/widgets  -> small reusable pieces of UI
//   screens/      -> one folder for each page of the app
// =============================================================
import 'package:flutter/material.dart';
import 'package:ssw3401_lab2/base/bottom_nav_bar.dart';
import 'package:ssw3401_lab2/base/res/styles/app_styles.dart';
import 'package:ssw3401_lab2/base/utils/app_routes.dart';
import 'package:ssw3401_lab2/screens/home/all_masjids.dart';
import 'package:ssw3401_lab2/screens/masjid_detail/masjid_detail.dart';
import 'package:ssw3401_lab2/screens/visits/visit_pass_screen.dart';
import 'package:ssw3401_lab2/screens/visits/visits_screen.dart';

// Every Dart program starts running from main().
void main() {
  runApp(const MyMasjidApp());
}

/// The root widget. It never changes by itself, so it is a StatelessWidget.
class MyMasjidApp extends StatelessWidget {
  const MyMasjidApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Masjid Journey',
      debugShowCheckedModeBanner: false, // hides the red "DEBUG" ribbon
      theme: AppStyles.theme, // one theme so every page looks consistent
      // "Named routes": each page has a name that we can navigate to.
      routes: {
        '/': (context) => const BottomNavBar(),
        AppRoutes.allMasjids: (context) => const AllMasjids(),
        AppRoutes.masjidDetail: (context) => const MasjidDetail(),
        AppRoutes.visits: (context) => const VisitsScreen(),
        AppRoutes.visitPass: (context) => const VisitPassScreen(),
      },
    );
  }
}
