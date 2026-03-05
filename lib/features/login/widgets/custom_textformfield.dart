import 'package:flutter/material.dart';

class CustomTextformfield extends StatelessWidget {
  CustomTextformfield({super.key, required this.controller, required this.hintText, this.obscureText, required this.validator});
  TextEditingController controller = TextEditingController();
  final String hintText;
  final String? Function(String?)? validator;
  final bool? obscureText;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      validator: validator,
      decoration: InputDecoration(
          border: OutlineInputBorder(),
          hintText: hintText
      ),
    );
  }
}
