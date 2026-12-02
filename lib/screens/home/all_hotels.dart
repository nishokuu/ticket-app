import 'package:flutter/material.dart';
import 'package:ticket_app/base/res/styles/app_styles.dart';
import 'package:ticket_app/base/utils/app_json.dart';
import 'package:ticket_app/base/utils/app_routes.dart';

class AllHotels extends StatelessWidget {
  const AllHotels({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppStyles.bgColor,
      appBar: AppBar(
        backgroundColor: AppStyles.bgColor,
        title: const Text('All Hotels'),
      ),
      body: Container(
        margin: const EdgeInsets.only(left: 8),
        child: GridView.builder(
          padding: const EdgeInsets.all(8),
          itemCount: hotelList.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 16.0,
            mainAxisSpacing: 16.0,
            mainAxisExtent: 205,
          ),
          itemBuilder: (context, index) {
            return _HotelGridItem(
              hotel: hotelList[index],
              index: index,
            );
          },
        ),
      ),
    );
  }
}

class _HotelGridItem extends StatelessWidget {
  final Map<String, dynamic> hotel;
  final int index;
  const _HotelGridItem({required this.hotel, required this.index});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.pushNamed(
          context,
          AppRoutes.hotelDetail,
          arguments: {'index': index},
        );
      },
      child: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: AppStyles.primaryColor,
          borderRadius: BorderRadius.circular(18),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            AspectRatio(
              aspectRatio: 1.5,
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  image: DecorationImage(
                    fit: BoxFit.cover,
                    image: AssetImage('assets/images/${hotel['image']}'),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 8),
            Padding(
              padding: const EdgeInsets.only(left: 6),
              child: Text(
                hotel['place'],
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: AppStyles.headlineStyle3
                    .copyWith(color: AppStyles.kakiColor),
              ),
            ),
            const SizedBox(height: 4),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 6),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    hotel['destination'],
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppStyles.headlineStyle3
                        .copyWith(color: Colors.white),
                  ),
                  Text(
                    '\$${hotel['price']}/night',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppStyles.headlineStyle4
                        .copyWith(color: AppStyles.kakiColor, fontSize: 12),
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
