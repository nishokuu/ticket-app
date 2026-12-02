import 'package:flutter/material.dart';
import 'package:ticket_app/base/res/styles/app_styles.dart';
import 'package:ticket_app/base/widgets/app_column_text_layout.dart';
import 'package:ticket_app/base/widgets/app_layout_builder_widget.dart';
import 'package:ticket_app/base/widgets/big_circle.dart';
import 'package:ticket_app/base/widgets/big_dot.dart';
import 'package:ticket_app/base/widgets/text_style_fourth.dart';
import 'package:ticket_app/base/widgets/text_style_third.dart';

class TicketView extends StatelessWidget {
  final Map<String, dynamic> ticket;
  final bool wholeScreen;

  /// null  -> blue/orange ticket (default look)
  /// true  -> white ticket (used on the Tickets screen)
  final bool? isColor;

  const TicketView({
    super.key,
    required this.ticket,
    this.wholeScreen = false,
    this.isColor,
  });

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final bool plain = isColor != null;

    return SizedBox(
      width: size.width * 0.85,
      height: 189,
      child: Container(
        margin: EdgeInsets.only(right: wholeScreen ? 0 : 16),
        child: Column(
          children: [
            // ---- blue part of the ticket ----
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: plain ? AppStyles.ticketColor : AppStyles.ticketBlue,
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(21),
                  topRight: Radius.circular(21),
                ),
              ),
              child: Column(
                children: [
                  Row(
                    children: [
                      TextStyleThird(
                        text: ticket['from']['code'],
                        isColor: isColor,
                      ),
                      Expanded(child: Container()),
                      BigDot(isColor: plain),
                      Expanded(
                        child: Stack(
                          children: [
                            SizedBox(
                              height: 24,
                              child: AppLayoutBuilderWidget(
                                sections: 6,
                                isColor: isColor,
                              ),
                            ),
                            Center(
                              child: Transform.rotate(
                                angle: 1.5,
                                child: Icon(
                                  Icons.local_airport_rounded,
                                  color: plain
                                      ? AppStyles.plainSecondColor
                                      : Colors.white,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      BigDot(isColor: plain),
                      Expanded(child: Container()),
                      TextStyleThird(
                        text: ticket['to']['code'],
                        isColor: isColor,
                      ),
                    ],
                  ),
                  const SizedBox(height: 3),
                  Row(
                    children: [
                      SizedBox(
                        width: 100,
                        child: TextStyleFourth(
                          text: ticket['from']['name'],
                          isColor: isColor,
                        ),
                      ),
                      Expanded(child: Container()),
                      TextStyleFourth(
                        text: ticket['flying_time'],
                        isColor: isColor,
                      ),
                      Expanded(child: Container()),
                      SizedBox(
                        width: 100,
                        child: TextStyleFourth(
                          text: ticket['to']['name'],
                          align: TextAlign.end,
                          isColor: isColor,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            // ---- circles + dashed line in the middle ----
            Container(
              color: plain ? AppStyles.ticketColor : AppStyles.ticketOrange,
              child: Row(
                children: [
                  BigCircle(isRight: false, isColor: isColor),
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.all(12),
                      child: AppLayoutBuilderWidget(
                        sections: 15,
                        width: 6,
                        isColor: isColor,
                      ),
                    ),
                  ),
                  BigCircle(isRight: true, isColor: isColor),
                ],
              ),
            ),

            // ---- orange part of the ticket ----
            Container(
              padding: const EdgeInsets.only(
                left: 16,
                right: 16,
                top: 10,
                bottom: 16,
              ),
              decoration: BoxDecoration(
                color: plain ? AppStyles.ticketColor : AppStyles.ticketOrange,
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(plain ? 0 : 21),
                  bottomRight: Radius.circular(plain ? 0 : 21),
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  AppColumnTextLayout(
                    topText: ticket['date'],
                    bottomText: 'DATE',
                    alignment: CrossAxisAlignment.start,
                    isColor: isColor,
                  ),
                  AppColumnTextLayout(
                    topText: ticket['departure_time'],
                    bottomText: 'Departure time',
                    alignment: CrossAxisAlignment.center,
                    isColor: isColor,
                  ),
                  AppColumnTextLayout(
                    topText: ticket['number'].toString(),
                    bottomText: 'Number',
                    alignment: CrossAxisAlignment.end,
                    isColor: isColor,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
