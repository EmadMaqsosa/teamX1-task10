import 'package:flutter/material.dart';
import 'package:task10/core/utils/app_text_style.dart';

class CustomAddresAuth extends StatelessWidget {
  const CustomAddresAuth({
    super.key,
    required this.title,
    required this.subTitle,
  });

  final String title;
  final String subTitle;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 4),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text(
            title,
            textAlign: TextAlign.center,
            style: AppTextStyle.bold700Size32.copyWith(fontSize: 30),
          ),
          const SizedBox(height: 8),
          Text(
            subTitle,
            textAlign: TextAlign.center,
            style: AppTextStyle.regular400Size16.copyWith(fontSize: 14),
          ),
        ],
      ),
    );
  }
}
