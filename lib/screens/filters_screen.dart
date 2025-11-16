import 'package:flutter/material.dart';
import 'package:traveling_app/models/filterAttributes.dart';
import 'package:traveling_app/widgets/app_drawer.dart';
import 'package:provider/provider.dart';

class FiltersScreen extends StatelessWidget {
  const FiltersScreen({super.key});

  static const screenRoute = '/filters';

  Widget buildSwitchListTile(
    String title,
    String subTitle,
    bool initVal,
    Function(bool) func,
  ) {
    return SwitchListTile(
      title: Text(title, style: TextStyle(fontFamily: 'ElMessiri', fontWeight: FontWeight.bold),),
      subtitle: Text(subTitle, style: TextStyle(fontFamily: 'ElMessiri')),
      value: initVal,
      onChanged: func,
    );
  }

  @override
  Widget build(BuildContext context) {
    final filterAtt = Provider.of<Filterattributes>(context, listen: true);

    return Scaffold(
      drawer: AppDrawer(),
      appBar: AppBar(title: Text('الفلترة'), toolbarHeight: 60),
      body: Column(
        children: [
          SizedBox(height: 10),
          Expanded(
            child: ListView(
              children: [
                buildSwitchListTile(
                  'الرحلات الصيفية',
                  'إظهار الرحلات الصيفية فقط',
                  filterAtt.isInSummer,
                  (newVal) {
                    filterAtt.changeSummerState(newVal);
                  },
                ),
                buildSwitchListTile(
                  'الرحلات الشتوية',
                  'إظهار الرحلات الشتوية فقط',
                  filterAtt.isInWinter,
                  (newVal) {
                    filterAtt.changeWinterState(newVal);
                  },
                ),
                buildSwitchListTile(
                  'الرحلات العائلية',
                  'إظهار الرحلات العائلية فقط',
                  filterAtt.isForFamilies,
                  (newVal) {
                    filterAtt.changeFamilyState(newVal);
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
