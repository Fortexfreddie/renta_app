import 'package:flutter/material.dart';
import 'package:renta_app/models/hotel_model.dart';
import 'package:renta_app/widgets/hotel_card.dart';
import 'package:renta_app/widgets/search_bar.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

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

      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.only(top: 16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [const CustomSearchBar(), const SizedBox(height: 16)],
            ),
          ),
        ),
      ),
    );
  }
}
