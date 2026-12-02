import 'package:flutter/material.dart';
import 'package:ssw3401_lab2/base/bottom_nav_bar.dart';
import 'package:ssw3401_lab2/base/utils/app_routes.dart';
import 'package:ssw3401_lab2/screens/home/all_masjids.dart';
import 'package:ssw3401_lab2/screens/home/all_tickets.dart';
import 'package:ssw3401_lab2/screens/masjid_detail/masjid_detail.dart';
import 'package:ssw3401_lab2/screens/ticket/ticket_screen.dart';

void main() {
  runApp(const MyMasjidApp());
}

class MyMasjidApp extends StatelessWidget {
  const MyMasjidApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      routes: {
        '/': (context) => const BottomNavBar(),
        AppRoutes.allTickets: (context) => const AllTickets(),
        AppRoutes.ticketView: (context) => const TicketScreen(),
        AppRoutes.allMasjids: (context) => const AllMasjids(),
        AppRoutes.masjidDetail: (context) => const MasjidDetail(),
      },
    );
  }
}