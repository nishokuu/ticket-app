import 'package:flutter/material.dart';
import 'package:ticket_app/base/res/styles/app_styles.dart';

class TicketPositionCircle extends StatelessWidget {
  final bool pos;
  const TicketPositionCircle({super.key, this.pos = false});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(3),
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(width: 2, color: AppStyles.textColor),
      ),
      child: CircleAvatar(
        maxRadius: 4,
        backgroundColor: pos ? Colors.white : AppStyles.textColor,
      ),
    );
  }
}
