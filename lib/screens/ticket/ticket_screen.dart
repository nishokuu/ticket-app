import 'package:barcode_widget/barcode_widget.dart';
import 'package:flutter/material.dart';
import 'package:ticket_app/base/res/media.dart';
import 'package:ticket_app/base/res/styles/app_styles.dart';
import 'package:ticket_app/base/utils/app_json.dart';
import 'package:ticket_app/base/widgets/app_column_text_layout.dart';
import 'package:ticket_app/base/widgets/app_layout_builder_widget.dart';
import 'package:ticket_app/base/widgets/ticket_view.dart';
import 'package:ticket_app/screens/search/widgets/app_ticket_tabs.dart';
import 'package:ticket_app/screens/ticket/widgets/ticket_position_circle.dart';

class TicketScreen extends StatefulWidget {
  const TicketScreen({super.key});

  @override
  State<TicketScreen> createState() => _TicketScreenState();
}

class _TicketScreenState extends State<TicketScreen> {
  int ticketIndex = 0;

  @override
  void didChangeDependencies() {
    final args = ModalRoute.of(context)?.settings.arguments;
    if (args != null) {
      ticketIndex = ((args as Map)['index'] as int).clamp(0, ticketList.length - 1);
    }
    super.didChangeDependencies();
  }

  @override
  Widget build(BuildContext context) {
    final ticket = ticketList[ticketIndex];
    final passenger = ticket['passenger'] ?? 'Flutter DB';
    final passport = ticket['passport'] ?? '5221 36869';
    final eticket = ticket['e_ticket'] ?? '2465 658494046865';
    final bookingCode = ticket['booking_code'] ?? 'B46859';
    final payment = ticket['payment'] ?? 'VISA *** 2462';
    final price = ticket['price'] ?? '\$249.99';
    return Scaffold(
      backgroundColor: AppStyles.bgColor,
      appBar: AppBar(
        backgroundColor: AppStyles.bgColor,
        title: const Text('Tickets'),
      ),
      body: Stack(
        children: [
          ListView(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            children: [
              const SizedBox(height: 10),
              const AppTicketTabs(firstTab: 'Upcoming', secondTab: 'Previous'),
              const SizedBox(height: 20),
              Container(
                padding: const EdgeInsets.only(left: 15),
                child: TicketView(ticket: ticket, isColor: true, wholeScreen: true),
              ),
              const SizedBox(height: 1),
              Container(
                color: AppStyles.ticketColor,
                margin: const EdgeInsets.symmetric(horizontal: 15),
                padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 20),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        AppColumnTextLayout(topText: passenger, bottomText: 'Passenger'),
                        AppColumnTextLayout(
                            topText: passport,
                            bottomText: 'Passport',
                            alignment: CrossAxisAlignment.end),
                      ],
                    ),
                    const SizedBox(height: 20),
                    const AppLayoutBuilderWidget(sections: 15, isColor: false),
                    const SizedBox(height: 20),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        AppColumnTextLayout(topText: eticket, bottomText: 'Number of E-ticket'),
                        AppColumnTextLayout(
                            topText: bookingCode,
                            bottomText: 'Booking code',
                            alignment: CrossAxisAlignment.end),
                      ],
                    ),
                    const SizedBox(height: 20),
                    const AppLayoutBuilderWidget(sections: 15, isColor: false),
                    const SizedBox(height: 20),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            Image.asset(AppMedia.visaCard, scale: 11, errorBuilder: (_, __, ___) => const Icon(Icons.credit_card)),
                            Text(' $payment', style: AppStyles.headlineStyle3),
                          ],
                        ),
                        AppColumnTextLayout(
                            topText: price.toString(),
                            bottomText: 'Payment method',
                            alignment: CrossAxisAlignment.end),
                      ],
                    ),
                  ],
                ),
              ),
              Container(
                margin: const EdgeInsets.symmetric(horizontal: 15),
                padding: const EdgeInsets.only(top: 20, bottom: 20),
                decoration: BoxDecoration(
                  color: AppStyles.ticketColor,
                  borderRadius: const BorderRadius.only(
                    bottomLeft: Radius.circular(21),
                    bottomRight: Radius.circular(21),
                  ),
                ),
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 15),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(15),
                    child: BarcodeWidget(
                      barcode: Barcode.code128(),
                      data: 'TICKET-${ticket['number']}-$bookingCode',
                      drawText: false,
                      color: AppStyles.textColor,
                      width: double.infinity,
                      height: 70,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 20),
              Container(
                padding: const EdgeInsets.only(left: 15),
                child: TicketView(ticket: ticket, wholeScreen: true),
              ),
              const SizedBox(height: 20),
            ],
          ),
          const Positioned(left: 22, top: 295, child: TicketPositionCircle()),
          const Positioned(right: 22, top: 295, child: TicketPositionCircle(pos: true)),
        ],
      ),
    );
  }
}
