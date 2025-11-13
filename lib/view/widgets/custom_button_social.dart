import 'package:ecommerce_application_/view/widgets/custom_text.dart';
import 'package:flutter/material.dart';

class CustomButtonSocial extends StatelessWidget {
  final String text;
  final String imageName;
  final Function()? onPressed;
  const CustomButtonSocial({
    required this.text ,
    required this.imageName,
    this.onPressed,
    super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        color: Colors.grey.shade200,
      ),
      child: MaterialButton(
        onPressed: onPressed,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        child: Row(
          children: [
            Image.asset(imageName, height: 30, width: 30),
            SizedBox(width: 80),
            CustomText(text: text, fontsize: 14),
          ],
        ),
      ),
    );
  }
}
