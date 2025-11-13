import 'package:ecommerce_application_/core/view_model/auth_view_model.dart';
import 'package:ecommerce_application_/view/auth/login_screen.dart';
import 'package:ecommerce_application_/view/widgets/custom_button.dart';
import 'package:ecommerce_application_/view/widgets/custom_text.dart';
import 'package:ecommerce_application_/view/widgets/custom_textformfield.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
class RegisterView extends GetWidget<AuthViewModel> {

GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(elevation: 0.0, backgroundColor: Colors.white,
      leading: GestureDetector(
        onTap: (){
          Get.off(LoginScreen());
        },
        child: Icon(Icons.arrow_back, color: Colors.black,
      ),)),
      body: Padding(
        padding: const EdgeInsets.only(left: 16.0, right: 16.0, top: 50),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              CustomText(text: "Sign Up"),
              SizedBox(height: 50),
              CustomTextformfield(
                text: "Name",
                hint: "Enter your Name",
                onSaved: (value) {
                  controller.name = value!;
                },
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Please enter your name";
                  }
                  return null;
                },
              ),
              SizedBox(height: 20),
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
                  return null;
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
                  }else{
                  return null;
                }
                }
              ),
              SizedBox(height: 50),
              CustomButton(
                text: "Sign Up",
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    _formKey.currentState!.save();
                    controller.CreateAccountwithEmailAndPassword();
                  }
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}