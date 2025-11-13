import 'package:ecommerce_application_/constants.dart';
import 'package:ecommerce_application_/core/view_model/auth_view_model.dart';
import 'package:ecommerce_application_/core/view_model/control_view_model.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'auth/login_screen.dart';
import 'home_view.dart';

class ControlView extends GetWidget<AuthViewModel> {
  Widget currentScreen = HomeView();
  @override
  Widget build(BuildContext context) {
    return Obx(() {
      return (Get.find<AuthViewModel>().user == null)
          ? LoginScreen()
          : GetBuilder<ControlViewModel>(
            init: Get.find<ControlViewModel>(),
            builder:(controller) => Scaffold(
                body: controller.currentScreen,
                bottomNavigationBar: bottomNavigationBar(),
              ),
          );
    });
  }

  Widget bottomNavigationBar() {
    return GetBuilder<ControlViewModel>(
      init: Get.find<ControlViewModel>(),

      builder: (controller) => BottomNavigationBar(
        items: [
          BottomNavigationBarItem(
            activeIcon: Padding(
              padding: const EdgeInsets.all(8),
              child: Text("Explore", style: TextStyle(color: primarycolor)),
            ),
            icon: Image.asset("assets/images/cursor.png", fit: BoxFit.contain, width: 20),
            label: "",
          ),
          BottomNavigationBarItem(
            activeIcon: Padding(
              padding: const EdgeInsets.all(8),
              child: Text("Cart", style: TextStyle(color: primarycolor)),
            ),
            icon: Image.asset("assets/images/trolley.png", fit: BoxFit.contain, width: 20),
            label: "",
          ),
          BottomNavigationBarItem(
            activeIcon: Padding(
              padding: const EdgeInsets.all(8),
              child: Text("Profile", style: TextStyle(color: primarycolor)),
            ),
            icon: Image.asset("assets/images/user.png", fit: BoxFit.contain, width: 20),
            label: "",
          ),
        ],
        currentIndex: controller.navigatorValue,
        onTap: (index) {
          controller.changeSelectedValue(index);

        },
        elevation: 0,
        backgroundColor: Colors.grey.shade200,
        selectedItemColor: Colors.black,
      ),
    );
  }
}
