import 'package:cart/view/cart.dart';
import 'package:cart/view/home.dart';
import 'package:cart/view/profile.dart';
import 'package:flutter/material.dart';

class Controller extends ChangeNotifier {
  int selectedIndex = 0;
  final List<Widget> screen = [const Home(), const Cart(), const Profile()];
  void updateIndex(int index) {
    selectedIndex = index;
    notifyListeners();
  }
}
