import 'package:flutter/material.dart';
import 'package:ticket_app/base/res/styles/app_styles.dart';
import 'package:ticket_app/base/utils/app_json.dart';

class HotelDetail extends StatefulWidget {
  const HotelDetail({super.key});

  @override
  State<HotelDetail> createState() => _HotelDetailState();
}

class _HotelDetailState extends State<HotelDetail> {
  int index = 0;
  bool isExpanded = false;

  static const String _description =
      "In one of London's business districts, 2 miles from the World Trade "
      'Center, this hotel offers a free shuttle to the beach and shopping '
      "malls. Holiday Inn Express Dubai's rooms are decorated in sandy brown "
      'tones and fitted with deluxe bedding. The living area features a '
      'loose-back sofa and TV with access to multilingual channels. At '
      'Holiday Inn Dubai, the front desk is open throughout the day, and the '
      'attentive staff can organize outdoor excursions, including desert '
      'safaris. Guests can order light snacks and sandwiches at the lobby '
      'bar, and a full breakfast is served every morning in the restaurant.';

  @override
  void didChangeDependencies() {
    // Grab the arguments passed through Navigator.pushNamed(arguments: ...).
    final args = ModalRoute.of(context)?.settings.arguments;
    if (args != null) {
      index = (args as Map)['index'] as int;
    }
    super.didChangeDependencies();
  }

  @override
  Widget build(BuildContext context) {
    final hotel = hotelList[index];

    return Scaffold(
      backgroundColor: AppStyles.bgColor,
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            automaticallyImplyLeading: false,
            leading: GestureDetector(
              onTap: () => Navigator.pop(context),
              child: Padding(
                padding: const EdgeInsets.all(8),
                child: Container(
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: AppStyles.primaryColor,
                  ),
                  child: const Icon(Icons.arrow_back, color: Colors.white),
                ),
              ),
            ),
            expandedHeight: 300,
            floating: false,
            pinned: true,
            backgroundColor: AppStyles.primaryColor,
            flexibleSpace: FlexibleSpaceBar(
              background: Stack(
                children: [
                  Positioned.fill(
                    child: Image.asset(
                      'assets/images/${hotel['image']}',
                      fit: BoxFit.cover,
                    ),
                  ),
                  Positioned(
                    bottom: 20,
                    right: 20,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 4,
                      ),
                      color: Color.fromRGBO(0, 0, 0, 0.5),
                      child: Text(
                        hotel['place'],
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 24,
                          shadows: [
                            Shadow(
                              blurRadius: 10.0,
                              color: AppStyles.primaryColor,
                              offset: const Offset(2, 2),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          SliverList(
            delegate: SliverChildListDelegate([
              Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      _description,
                      maxLines: isExpanded ? null : 5,
                      overflow: isExpanded
                          ? TextOverflow.visible
                          : TextOverflow.ellipsis,
                      style: AppStyles.textStyle.copyWith(fontSize: 14),
                    ),
                    GestureDetector(
                      onTap: () => setState(() => isExpanded = !isExpanded),
                      child: Text(
                        isExpanded ? 'Less' : 'More',
                        style: AppStyles.textStyle.copyWith(
                          color: AppStyles.primaryColor,
                          fontSize: 14,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(16),
                child: Text(
                  'More Images',
                  style: AppStyles.textStyle
                      .copyWith(fontSize: 20, fontWeight: FontWeight.bold),
                ),
              ),
              SizedBox(
                height: 200,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: hotelList.length,
                  itemBuilder: (context, i) {
                    return Container(
                      width: 200,
                      margin: const EdgeInsets.only(left: 16),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        image: DecorationImage(
                          fit: BoxFit.cover,
                          image: AssetImage(
                            'assets/images/${hotelList[i]['image']}',
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
              const SizedBox(height: 24),
            ]),
          ),
        ],
      ),
    );
  }
}
