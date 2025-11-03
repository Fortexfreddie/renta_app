import 'package:flutter/material.dart';
import 'package:renta_app/models/hotel_model.dart';
import 'package:renta_app/widgets/hotel_card.dart';
import 'package:renta_app/widgets/search_bar.dart';

class BookingsPage extends StatelessWidget {
  const BookingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Image.asset('assets/image_1.1.png'),
        ),

        title: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: MainAxisSize.min, // Important to keep the Row compact
          children: [
            Icon(
              Icons.home_filled,
              size: 28,
              color: Theme.of(context).primaryColor,
            ),
            const SizedBox(width: 5),
            const Text(
              'Renta',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 24),
            ),
          ],
        ),

        // Tell the AppBar to center the title
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications, size: 28, color: Colors.grey),
            onPressed: () {
              // Handle notification tap
            },
          ),
          const SizedBox(width: 10),
        ],
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(
            10.0,
          ), // Sets the height of the divider
          child: Container(
            color: Colors.grey.shade200, // Color of the divider
            height: 1.0,
          ),
        ),
      ),

      body: GestureDetector(
        onTap: () {
          FocusScope.of(context).unfocus();
        },
        child: SafeArea(
          child: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.only(top: 16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const CustomSearchBar(),

                  // Filter Buttons
                  Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16.0,
                      vertical: 8.0,
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        _buildFilterButton(context, 'Sort', Icons.swap_vert),
                        _buildFilterButton(
                          context,
                          'Filters',
                          Icons.filter_list,
                        ),
                        _buildFilterButton(context, 'Location', Icons.map),
                      ],
                    ),
                  ),

                  // Hotel List
                  ListView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),

                    itemCount: dummyHotels.length,
                    itemBuilder: (context, index) {
                      return HotelCard(hotel: dummyHotels[index]);
                    },
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  // Helper widget to build the filter buttons
  Widget _buildFilterButton(BuildContext context, String text, IconData icon) {
    return TextButton.icon(
      icon: Icon(icon, color: Colors.grey.shade700, size: 20),
      label: Text(
        text,
        style: TextStyle(color: Colors.grey.shade700, fontSize: 14),
      ),
      style: TextButton.styleFrom(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
          side: BorderSide(color: Colors.grey.shade300),
        ),
        backgroundColor: Colors.white,
      ),
      onPressed: () {
        // Handle filter tap
      },
    );
  }
}
