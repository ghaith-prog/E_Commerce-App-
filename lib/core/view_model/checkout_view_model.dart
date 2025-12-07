import 'package:ecommerce_application_/Helper/enum.dart';
import 'package:ecommerce_application_/constants.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CheckoutViewModel extends GetxController {
  int get index => _index;
  int _index = 0;
  Pages get pages => _pages;
  Pages _pages = Pages.deliveryTime;

  // Delivery selection
  Delivery _selectedDelivery = Delivery.standard;
  Delivery get selectedDelivery => _selectedDelivery;

  void setDelivery(Delivery delivery) {
    _selectedDelivery = delivery;
    update();
  }

  // Address fields
  bool _billingSameAsDelivery = true;
  bool get billingSameAsDelivery => _billingSameAsDelivery;

  void setBillingSameAsDelivery(bool value) {
    _billingSameAsDelivery = value;
    update();
  }

  String street1 = "21, Alex Davidson Avenue";
  String street2 = "Opposite Omegatron, Vicent Quarters";
  String city = "Victoria Island";
  String state = "Lagos State";
  String country = "Nigeria";
  GlobalKey<FormState> Formstate = GlobalKey();

  void changeindex(int i) {
    if (i >= 0 && i <= 2) {
      _index = i;
      if (i == 0) {
        _pages = Pages.deliveryTime;
      } else if (i == 1) {
        _pages = Pages.addAddress;
      } else if (i == 2) {
        Formstate.currentState?.save();
        if (Formstate.currentState!.validate()) {
          _pages = Pages.summary;
          _index = i;   
        }
      }
      update();
    }
  }

  void goBack() {
    if (_index > 0) {
      changeindex(_index - 1);
    }
  }

  Color getColor(int i) {
    if (i <= _index) {
      return Colors.teal;
    } else {
      return todoColor;
    }
  }
}
