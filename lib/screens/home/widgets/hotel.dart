import 'package:flutter/material.dart';
import 'package:ticket_app/base/res/styles/app_styles.dart';
import 'package:ticket_app/base/utils/app_json.dart';
import 'package:ticket_app/base/utils/app_routes.dart';

/// Hotel card shown in the horizontal list on the home screen.
class Hotel extends StatelessWidget {
  final Map<String, dynamic> hotel;
  const Hotel({super.key, required this.hotel});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    // Position of this hotel in the shared list; passed to the detail screen.
    final int index = hotelList.indexOf(hotel);

    return GestureDetector(
      onTap: () {
        Navigator.pushNamed(
          context,
          AppRoutes.hotelDetail,
          arguments: {'index': index < 0 ? 0 : index},
        );
      },
      child: Container(
        width: size.width * 0.6,
        height: 350,
        padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 17),
        margin: const EdgeInsets.only(right: 17),
        decoration: BoxDecoration(
          color: AppStyles.primaryColor,
          borderRadius: BorderRadius.circular(18),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              height: 180,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                color: AppStyles.primaryColor,
                image: DecorationImage(
                  fit: BoxFit.cover,
                  image: AssetImage('assets/images/${hotel['image']}'),
                ),
              ),
            ),
            const SizedBox(height: 12),
            Text(
              hotel['place'],
              style: AppStyles.headlineStyle2
                  .copyWith(color: AppStyles.kakiColor),
            ),
            const SizedBox(height: 5),
            Text(
              hotel['destination'],
              style: AppStyles.headlineStyle3.copyWith(color: Colors.white),
            ),
            const SizedBox(height: 8),
            Text(
              '\$${hotel['price']}/night',
              style: AppStyles.headlineStyle1
                  .copyWith(color: AppStyles.kakiColor, fontSize: 22),
            ),
          ],
        ),
      ),
    );
  }
}
