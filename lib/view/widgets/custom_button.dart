import 'package:ecommerce_application_/constants.dart';
import 'package:ecommerce_application_/view/widgets/custom_text.dart';
import 'package:flutter/material.dart';

class CustomButton extends StatelessWidget {
  final String text;
  final Function ()? onPressed;
  const CustomButton({
    required this.text,
    this.onPressed,
    super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialButton(onPressed: onPressed,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(10),
    ),
    color: primarycolor,
    padding: EdgeInsets.symmetric(vertical: 10, horizontal: 50),
    child: CustomText(
      text: text,
      fontsize: 17,
      alignment: Alignment.center,
      color: Colors.white,
    ),
    );
  }
}
