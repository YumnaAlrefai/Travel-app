import 'package:flutter/material.dart';
import 'package:traveling_app/screens/categories_screen.dart';
import 'package:traveling_app/screens/favorites_screen.dart';
import 'package:traveling_app/widgets/app_drawer.dart';

class TabsScreen extends StatelessWidget {
  const TabsScreen({super.key});

  static const screenRoute = '/tabs';
  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        drawer: AppDrawer(),
        appBar: AppBar(
          toolbarHeight: 80,
          title: Text('المناطق السياحية'),
          bottom: TabBar(
            labelStyle: TextStyle(fontWeight: FontWeight.bold, fontFamily: 'ElMessiri'),
            labelColor: Theme.of(context).colorScheme.secondary,
            unselectedLabelColor: Colors.white70,
            indicator: UnderlineTabIndicator(
              borderSide: BorderSide(
                width: 3,
                color: Theme.of(context).colorScheme.secondary,
              ),
            ),
            indicatorSize: TabBarIndicatorSize.tab,
            tabs: [
              Tab(icon: Icon(Icons.category), text: 'التصنيفات'),
              Tab(icon: Icon(Icons.favorite), text: 'المفضلة'),
            ],
          ),
        ),
        body: TabBarView(children: [CategoriesScreen(), FavoritesScreen()]),
      ),
    );
  }
}
