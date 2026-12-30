import 'package:task10/core/utils/app_text_style.dart';
import 'package:task10/core/widgets/custom_text_field.dart';
import 'package:flutter/material.dart';

class CustomBuildTextField extends StatelessWidget {
  const CustomBuildTextField({
    super.key,
    required this.title,
    required this.hint,
    this.suffixIcon,
    this.controller,
    this.keyboardType,
    this.validator,
    this.obscureText,
    this.prefixIcon,
  });

  final String title;
  final String hint;
  final Widget? suffixIcon;
  final TextEditingController? controller;
  final TextInputType? keyboardType;
  final String? Function(String?)? validator;
  final bool? obscureText;
  final Widget? prefixIcon;

  @override
  Widget build(BuildContext context) {
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Text(
        title,
<<<<<<< HEAD
        style: AppTextStyle.medium500Size16.copyWith(fontSize: 15)
=======
        style: AppTextStyle.medium500Size16
>>>>>>> e77e7802bc64e3455c34de741c90c2295b31d697
      ),
      const SizedBox(height: 12),
      CustomTextField(
        controller: controller,
        keyboardType: keyboardType,
        validator: validator,
        obscureText: obscureText ?? false,
        hint: hint,
        suffixIcon: suffixIcon,
        prefixIcon: prefixIcon,
      ),
    ]);
  }
}
