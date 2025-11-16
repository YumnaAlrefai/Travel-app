import 'package:flutter/material.dart';
import 'package:traveling_app/data.dart';
import 'package:traveling_app/widgets/category_item.dart';
class CategoriesScreen extends StatelessWidget {
  const CategoriesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.blue[50],
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: GridView.builder(
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            childAspectRatio: 7/9,
            mainAxisSpacing: 12,
            crossAxisSpacing: 12  
          ),
          itemCount: Category_data.length,
          itemBuilder: (context, index) => CategoryItem(id: Category_data[index].id, title: Category_data[index].title, imageUrl: Category_data[index].imageUrl),
        ),
      )
    );
  }
}