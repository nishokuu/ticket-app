import 'package:flutter/material.dart';
import 'package:ticket_app/base/res/styles/app_styles.dart';
import 'package:ticket_app/base/utils/app_json.dart';
import 'package:ticket_app/base/utils/app_routes.dart';
import 'package:ticket_app/base/widgets/ticket_view.dart';

class AllTickets extends StatelessWidget {
  const AllTickets({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppStyles.bgColor,
      appBar: AppBar(
        backgroundColor: AppStyles.bgColor,
        title: const Text('All Tickets'),
      ),
      body: ListView(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        children: [
          Column(
            children: ticketList.map((singleTicket) {
              return GestureDetector(
                onTap: () {
                  final index = ticketList.indexOf(singleTicket);
                  Navigator.pushNamed(
                    context,
                    AppRoutes.ticketScreen,
                    arguments: {'index': index},
                  );
                },
                child: Container(
                  margin: const EdgeInsets.only(bottom: 20),
                  child: TicketView(
                    ticket: singleTicket,
                    wholeScreen: true,
                  ),
                ),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }
}
