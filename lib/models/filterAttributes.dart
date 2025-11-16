import 'package:flutter/widgets.dart';

class Filterattributes with ChangeNotifier {
  bool isInSummer = false;
  bool isInWinter = false;
  bool isForFamilies = false;

  void changeSummerState(bool newVal) {
    isInSummer = newVal;
    notifyListeners();
  }

  void changeWinterState(bool newVal) {
    isInWinter = newVal;
    notifyListeners();
  }

  void changeFamilyState(bool newVal) {
    isForFamilies = newVal;
    notifyListeners();
  }
}
