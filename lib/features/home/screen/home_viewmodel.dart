import 'package:flutter/material.dart';

class HomeViewmodel extends ChangeNotifier {
  int selectedButton = -1;
  int selectedButton1 = -1;

  void selectQuestion1(int index) {
    selectedButton = index;
    notifyListeners();
  }

  void selectQuestion2(int index) {
    selectedButton1 = index;
    notifyListeners();
  }
}
