import 'package:ecommerce_application_/view/cart_view.dart';
import 'package:ecommerce_application_/view/home_view.dart';
import 'package:ecommerce_application_/view/profile_view.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ControlViewModel extends GetxController{
  int _navigatorValue = 0;
  get navigatorValue => _navigatorValue;
  Widget _currentScreen = HomeView();
  Widget get currentScreen => _currentScreen;
  void changeSelectedValue(int selectedValue){
    _navigatorValue = selectedValue;
    switch (selectedValue) {
            case 0:
              _currentScreen = HomeView();
              break;
            case 1:
             _currentScreen = CartView();
              break;
            case 2:
              _currentScreen = ProfileView();
              break;
          }
    update();
  }
}