import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:traveling_app/models/favourite_trips.dart';
import 'package:traveling_app/widgets/trip_item.dart';

class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final favProvider = Provider.of<FavouriteTrips>(context);
    return Center(
      child: favProvider.favouriteTrips.isEmpty
          ? Text('لا يوجد عناصر', style: TextStyle(fontFamily: 'ElMessiri'),)
          : ListView.builder(
              itemCount: favProvider.favouriteTrips.length,
              itemBuilder: (context, index) => TripItem(
                id: favProvider.favouriteTrips[index].id,
                title: favProvider.favouriteTrips[index].title,
                imageUrl: favProvider.favouriteTrips[index].imageUrl,
                duration: favProvider.favouriteTrips[index].duration,
                season: favProvider.favouriteTrips[index].season,
                tripType: favProvider.favouriteTrips[index].tripType,
              ),
            ),
    );
  }
}
