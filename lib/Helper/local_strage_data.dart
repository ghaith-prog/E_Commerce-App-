import 'dart:convert';

import 'package:ecommerce_application_/constants.dart';
import 'package:ecommerce_application_/model/user_model.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LocalStrageData extends GetxController {
  setUser(UserModel usermodel) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setString(CACHCED_USER_DATA, json.encode(usermodel.toJson()));
  }

  _getUserData() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    var value = prefs.getString(CACHCED_USER_DATA);
    return UserModel.fromJson(jsonDecode(value ?? '{}'));
  }

  Future<UserModel?> get getUser async {
    try {
      UserModel userModel = await _getUserData();
      if (userModel == null) {
        return null;
      }
      return userModel;
    } catch (e) {
      print(e.toString());
      return null;
    }
  }

  void deleteUser() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.clear();
  }
}
