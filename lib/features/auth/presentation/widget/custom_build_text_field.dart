
import 'package:flutter/material.dart';
import 'package:task8/core/utils/app_colors.dart';
import 'package:task8/core/widgets/custom_text_field.dart';


class CustomBuildTextField extends StatelessWidget {
  const CustomBuildTextField({
    super.key,
    required this.title,
    required this.initialValue,
    required this.onSaved,
    this.prefixText,
   this.enabled,
    this.maxLines =1, this.obscureText
  });

  final String title;
  final String initialValue;
  final Function(String) onSaved;
  final String? prefixText;
  final bool? enabled ;
final int maxLines;
final bool? obscureText;
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w500,
          ),
        ),
        const SizedBox(height: 10),
        CustomTextField(
          obscureText: obscureText,
          hint: "",
          initialValue: initialValue,
          enabled: enabled,
          maxLines: maxLines,
          onSaved: (value) {
            onSaved(value!.trim());
          },
          suffixIcon:  Icon(
            Icons.check,
            size: 15,
            color: AppColors.primaryColor,
          ),
        ),
        const SizedBox(height: 20),
      ],
    );
  }
}
