import 'package:ecommerce_application_/view/widgets/custom_text.dart';
import 'package:flutter/material.dart';

class CustomTextformfield extends StatelessWidget {
  final String text;
  final String hint;
  final Function (String?)? onSaved;
  final Function (String)? onChanged;
  final String? Function (String?)? validator;
  final TextEditingController? controller;
  const CustomTextformfield({
      required this.text ,
      required this.hint ,
       this.onSaved,
       this.onChanged,
       this.validator,
       this.controller,
    super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      child: Column(
        children: [
          CustomText(text: text, fontsize: 14, color: Colors.grey.shade800),
          TextFormField(
            controller: controller,
            onSaved: onSaved,
            onChanged: onChanged,
            validator: validator,
            decoration: InputDecoration(
              hintText: hint,
              hintStyle: TextStyle(color: Colors.grey, fontSize: 14),
              fillColor: Colors.white,
            ),
          ),
        ],
      ),
    );
  }
}
