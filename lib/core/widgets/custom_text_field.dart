
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:task10/core/utils/app_colors.dart';
import 'package:task10/core/utils/app_text_style.dart';

class CustomTextField extends StatelessWidget {
  const CustomTextField({
    super.key,
    required this.hint,
    this.suffixIcon,
    this.controller,
    this.keyboardType,
    this.obscureText,
    this.validator,
    this.initialValue,
    this.onSaved,
    this.prefixIcon,
    this.onChanged,
  });

  final String hint;
  final Widget? suffixIcon;
  final TextEditingController? controller;
  final TextInputType? keyboardType;
  final String? Function(String?)? validator;
  final bool? obscureText;
  final String? initialValue;
  final void Function(String?)? onSaved;
  final Widget? prefixIcon;
  final ValueChanged<String>? onChanged;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      initialValue: initialValue,
      onSaved: onSaved,
      onChanged: onChanged,
      controller: controller,
      keyboardType: keyboardType,
      validator: validator,
      obscureText: obscureText ?? false,
      decoration: InputDecoration(
        hintText: hint,
<<<<<<< HEAD
        hintStyle: AppTextStyle.medium500Size14.copyWith(fontSize: 14),
        suffixIcon: suffixIcon,
        prefixIcon: prefixIcon,
        filled: true,
        fillColor: AppColor.backgrondColor,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 14,
          vertical: 15,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10.r),
          borderSide: BorderSide(color: AppColor.backgrondColor, width: 1),
=======
        hintStyle: AppTextStyle.medium500Size14,
        suffixIcon: suffixIcon,
        prefixIcon: prefixIcon,
        filled: true,
        fillColor: AppColor.backColor,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 14,
          vertical: 16,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10.r),
          borderSide: BorderSide(color: AppColor.backColor, width: 1),
>>>>>>> e77e7802bc64e3455c34de741c90c2295b31d697
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10.r),
          borderSide: BorderSide(color: AppColor.primaryColor, width: 1),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10.r),
<<<<<<< HEAD
          borderSide: BorderSide(color: AppColor.backgrondColor, width: 1),
=======
          borderSide: BorderSide(color: AppColor.backColor, width: 1),
>>>>>>> e77e7802bc64e3455c34de741c90c2295b31d697
        ),
      ),
    );
  }
}
