import 'package:ecommerce_application_/core/view_model/profile_view_model.dart';
import 'package:flutter/material.dart';
import 'package:get/get_state_manager/src/simple/get_state.dart';

class ProfileView extends StatelessWidget {
  const ProfileView({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<ProfileViewModel>(
      init: ProfileViewModel(),
      builder: (controller) => Scaffold(
        body: Container(
          child: Center(
            child: MaterialButton(
              onPressed: () {
                controller.signOut();
              },
              child: Text("Sign Out"),
            ),
          ),
        ),
      ),
    );
  }
}
