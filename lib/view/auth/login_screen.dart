import 'package:ecommerce_application_/constants.dart';
import 'package:ecommerce_application_/core/view_model/auth_view_model.dart';
import 'package:ecommerce_application_/view/auth/register_view.dart';
import 'package:ecommerce_application_/view/widgets/custom_button.dart';
import 'package:ecommerce_application_/view/widgets/custom_button_social.dart';
import 'package:ecommerce_application_/view/widgets/custom_text.dart';
import 'package:ecommerce_application_/view/widgets/custom_textformfield.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/state_manager.dart';

class LoginScreen extends GetWidget<AuthViewModel> {
  GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(elevation: 0.0, backgroundColor: Colors.white),
      body: Padding(
        padding: const EdgeInsets.only(left: 16.0, right: 16.0, top: 50),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  CustomText(text: "Welcome"),
                  GestureDetector(
                    onTap: () {
                      Get.to(RegisterView());
                    },
                    child: CustomText(
                      text: "Sign Up",
                      fontsize: 18,
                      color: primarycolor,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 20),
              CustomText(
                text: "Sign in to Continue",
                fontsize: 16,
                color: Colors.grey,
              ),
              SizedBox(height: 50),
              CustomTextformfield(
                text: "Email",
                hint: "Enter your Email",
                onSaved: (value) {
                  controller.email = value!;
                },
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Please enter your email";
                  }
                  return "Email Error";
                },
              ),
              SizedBox(height: 20),
              CustomTextformfield(
                text: "Password",
                hint: "********",
                onSaved: (value) {
                  controller.password = value!;
                },
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Please enter your password";
                  }
                  return "Password Error";
                },
              ),
              SizedBox(height: 20),
              CustomText(
                text: "Forgot Password?",
                fontsize: 14,
                alignment: Alignment.topRight,
              ),
              SizedBox(height: 50),
              CustomButton(
                text: "Sign In",
                onPressed: () {
                  _formKey.currentState!.save();
                  if (_formKey.currentState!.validate()) {
                    controller.SignInwithEmailAndPassword();
                  }
                },
              ),
              SizedBox(height: 20),
              CustomText(
                fontsize: 13,
                text: "--OR--",
                alignment: Alignment.center,
              ),
              SizedBox(height: 20),
              CustomButtonSocial(
                text: "Sign in with Google",
                imageName: "assets/images/google.png",
                onPressed: () {
                  controller.googleSignIn();
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
