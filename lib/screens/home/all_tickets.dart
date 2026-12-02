import 'package:flutter/material.dart';
import 'package:ssw3401_lab2/base/data/app_info_list.dart';
import 'package:ssw3401_lab2/base/utils/app_routes.dart';
import 'package:ssw3401_lab2/base/widgets/ticket_view.dart';

class AllTickets extends StatelessWidget {
  const AllTickets({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('All Tickets')),
      body: ListView.builder(
        itemCount: visitList.length,
        itemBuilder: (context, index) {
          return GestureDetector(
            onTap: () => Navigator.pushNamed(
              context,
              AppRoutes.ticketView,
              arguments: {'index': index},
            ),
            child: Container(
              margin: const EdgeInsets.only(bottom: 20),
              child: TicketView(ticket: visitList[index], wholeScreen: true),
            ),
          );
        },
      ),
    );
  }
}