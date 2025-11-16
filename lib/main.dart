import 'package:provider/provider.dart';
import 'package:traveling_app/models/favourite_trips.dart';
import 'package:traveling_app/models/filterAttributes.dart';
import 'package:traveling_app/screens/category_trips_screen.dart';
import 'package:traveling_app/screens/filters_screen.dart';
import 'package:traveling_app/screens/tabs_screen.dart';
import 'package:traveling_app/screens/trip_details_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (context) => Filterattributes(),
        ), 
        ChangeNotifierProvider(
          create: (context) => FavouriteTrips(),
        ),
      ],
      child: MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Travel App',
      localizationsDelegates: [
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: [Locale('ar', 'AE')],
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSwatch(
          primarySwatch: Colors.blue,
        ).copyWith(secondary: Colors.amber),
        fontFamily: 'ElMessiri',
        appBarTheme: AppBarTheme(
          backgroundColor: Colors.blue, 
          foregroundColor: Colors.white,
          toolbarTextStyle: TextStyle(
            color: Colors.white,
            fontSize: 22,
            fontFamily: 'ElMessiri',
            fontWeight: FontWeight.bold,
          ),
          titleTextStyle: TextStyle(
            color: Colors.white,
            fontSize: 22,
            fontFamily: 'ElMessiri',
            fontWeight: FontWeight.bold,
          ),
          centerTitle: true,
        ),
        textTheme: ThemeData.light().textTheme.copyWith(
          headlineLarge: TextStyle(
            color: Colors.blue,
            fontSize: 24,
            fontFamily: 'ElMessiri',
            fontWeight: FontWeight.bold,
          ),
          headlineMedium: TextStyle(
            color: Colors.white,
            fontSize: 26,
            fontFamily: 'ElMessiri',
            fontWeight: FontWeight.bold,
          ),
        ),
        switchTheme: SwitchThemeData(
          thumbColor: WidgetStateProperty.resolveWith<Color?>((states) {
            if (states.contains(WidgetState.selected)) {
              return Colors.amber; // لما يكون on
            }
            return Colors.grey; // لما يكون off
          }),
          trackColor: WidgetStateProperty.resolveWith<Color?>((states) {
            if (states.contains(WidgetState.selected)) {
              return Colors.amber.shade200;
            }
            return Colors.grey.shade300;
          }),
        ),
      ),
      home: TabsScreen(),
      routes: {
        TabsScreen.screenRoute: (context) => TabsScreen(),
        CategoryTripsScreen.screenRoute: (context) => CategoryTripsScreen(),
        TripDetailsScreen.screenRoute: (context) => TripDetailsScreen(),
        FiltersScreen.screenRoute: (context) => FiltersScreen()
      },
    );
  }
}
