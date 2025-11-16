import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:traveling_app/data.dart';
import 'package:traveling_app/models/filterAttributes.dart';
import 'package:traveling_app/widgets/trip_item.dart';

class CategoryTripsScreen extends StatelessWidget {
  static const screenRoute = '/category-trips';
  CategoryTripsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final CategoryRoute =
        ModalRoute.of(context)!.settings.arguments as Map<String, String>;
    final String categoryId = CategoryRoute['id']!;
    final String categoryTitle = CategoryRoute['title']!;
    final filterAtt = Provider.of<Filterattributes>(context);
    final filteredTrips = Trips_data.where(
       (trip) => trip.categories.contains(categoryId)&&
        (!filterAtt.isInSummer || trip.isInSummer) &&
        (!filterAtt.isInWinter || trip.isInWinter) &&
        (!filterAtt.isForFamilies || trip.isForFamilies),
    ).toList();

    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 60,
        backgroundColor: Colors.blue,
        title: Text(categoryTitle),
      ),
      backgroundColor: Colors.blue[50],
      body: Padding(
        padding: const EdgeInsets.all(10.0),
        child: ListView.builder(
          itemCount: filteredTrips.length,
          itemBuilder: (context, index) => TripItem(
            id: filteredTrips[index].id,
            title: filteredTrips[index].title,
            imageUrl: filteredTrips[index].imageUrl,
            duration: filteredTrips[index].duration,
            season: filteredTrips[index].season,
            tripType: filteredTrips[index].tripType,
          ),
        ),
      ),
    );
  }
}
