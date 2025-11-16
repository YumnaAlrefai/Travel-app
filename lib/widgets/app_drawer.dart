import 'package:flutter/material.dart';
import 'package:traveling_app/screens/filters_screen.dart';
import 'package:traveling_app/screens/tabs_screen.dart';

class AppDrawer extends StatelessWidget {
  const AppDrawer({super.key});

  ListTile buildListTile(
    BuildContext context,
    String text,
    IconData icon,
    VoidCallback func,
  ) {
    return ListTile(
      leading: Icon(icon, color: Theme.of(context).colorScheme.primary),
      title: Text(
        text,
        style: TextStyle(fontSize: 18, fontFamily: 'ElMessiri'),
      ),
      onTap: func,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: Column(
        children: [
          Container(
            width: double.infinity,
            height: 85,
            alignment: Alignment.center,
            color: Theme.of(context).colorScheme.secondary,
            child: Text(
              'دليلك السياحي',
              style: TextStyle(
                fontSize: 22,
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontFamily: 'ElMessiri',
              ),
            ),
          ),
          SizedBox(height: 30),
          buildListTile(context, 'الرحلات', Icons.card_travel_rounded, () {
            Navigator.of(context).pushReplacementNamed(TabsScreen.screenRoute);
          }),
          buildListTile(context, 'الفلترة', Icons.filter_list, () {
            Navigator.of(context).pushReplacementNamed(FiltersScreen.screenRoute);
          }),
        ],
      ),
    );
  }
}
