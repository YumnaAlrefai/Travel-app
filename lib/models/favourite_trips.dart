import 'package:flutter/foundation.dart';
import 'package:traveling_app/models/trip.dart';

class FavouriteTrips with ChangeNotifier {
  List<Trip> favouriteTrips = [];

  void addTrip(Trip trip) {
    favouriteTrips.add(trip);
    notifyListeners();
  }

  void removeTrip(Trip trip) {
    favouriteTrips.remove(trip);
    notifyListeners();
  }

  bool isFavorite(Trip trip) {
    return favouriteTrips.contains(trip);
  }
}
