import 'package:flutter/material.dart';

class CustomText extends StatelessWidget {
  final String text;
  final double fontsize;
  final Color color;
  final Alignment alignment;
  final double height;
  const CustomText({
    this.text = "",
    this.fontsize = 30,
    this.color = Colors.black,
    this.alignment = Alignment.topLeft,
    this.height = 1,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      alignment: alignment,
      child: Text(
        text,
        style: TextStyle(
          fontSize: fontsize,
          height: height,
          fontWeight: FontWeight.bold,
          color: color,
        ),
      ),
    );
  }
}
