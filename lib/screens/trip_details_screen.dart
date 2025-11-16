import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:traveling_app/data.dart';
import 'package:traveling_app/models/favourite_trips.dart';
import 'package:traveling_app/models/trip.dart';


class TripDetailsScreen extends StatelessWidget {
  static const screenRoute = '/trip-details';
  const TripDetailsScreen({super.key});

  Widget buildTitle(BuildContext context, String text) {
    return Container(
      padding: EdgeInsets.all(2),
      margin: EdgeInsets.only(right: 5),
      alignment: Alignment.topRight,
      child: Text(text, style: Theme.of(context).textTheme.headlineLarge),
    );
  }

  Widget buildListViewContainer(BuildContext context, ListView list) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 13, vertical: 10),
      width: double.infinity,
      child: list,
    );
  }

  @override
  Widget build(BuildContext context) {
    final selectedTripId = ModalRoute.of(context)!.settings.arguments as String;
    Trip selectedTrip = Trips_data.firstWhere(
      (trip) => trip.id == selectedTripId,
    );
    final favProvider = Provider.of<FavouriteTrips>(context);
    bool isFav = favProvider.isFavorite(selectedTrip);

    return Scaffold(
      appBar: AppBar(title: Text(selectedTrip.title)),
      backgroundColor: Colors.blue[50],
      body: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              margin: EdgeInsets.only(bottom: 23),
              height: 300,
              width: double.infinity,
              child: Image.network(selectedTrip.imageUrl, fit: BoxFit.cover),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 15),
              child: Column(children: [buildTitle(context, 'الأنشطة:')]),
            ),
            buildListViewContainer(
              context,
              ListView.builder(
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                itemCount: selectedTrip.activities.length,
                itemBuilder: (context, index) => Card(
                  elevation: 0.3,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      vertical:10.0,
                      horizontal: 12,
                    ),
                    child: Text(selectedTrip.activities[index], style: TextStyle(fontFamily: 'ElMessiri'),),
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 17, vertical: 5),
              child: Column(
                children: [buildTitle(context, 'البرنامج اليومي:')],
              ),
            ),
            buildListViewContainer(
              context,
              ListView.builder(
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                itemCount: selectedTrip.program.length,
                itemBuilder: (context, index) => Card(
                  elevation: 0.3,
                  child: Padding(
                    padding: const EdgeInsets.all(3.0),
                    child: ListTile(
                      leading: Container(
                        padding: EdgeInsets.all(1.5),
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: Colors.black,
                        ),
                        child: CircleAvatar(
                          backgroundColor: Theme.of(
                            context,
                          ).colorScheme.secondary,
                          child: Center(
                            child: Text(
                              'اليوم ${index + 1}',
                              style: TextStyle(
                                fontFamily: 'ElMessiri',
                                fontSize: 10,
                                color: Colors.black,
                              ),
                            ),
                          ),
                        ),
                      ),
                      title: Text(selectedTrip.program[index],
                        style: TextStyle(fontFamily: 'ElMessiri', fontSize: 14),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          isFav
              ? favProvider.removeTrip(selectedTrip)
              : favProvider.addTrip(selectedTrip);
        },
        shape: CircleBorder(),
        backgroundColor: Theme.of(context).colorScheme.secondary,
        child: isFav ? Icon(Icons.favorite) : Icon(Icons.favorite_border),
      ),
    );
  }
}
