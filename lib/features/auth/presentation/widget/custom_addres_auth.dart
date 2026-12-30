<<<<<<< HEAD
import 'package:flutter/material.dart';
import 'package:task10/core/utils/app_text_style.dart';
=======

import 'package:task10/core/utils/app_text_style.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
>>>>>>> e77e7802bc64e3455c34de741c90c2295b31d697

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
<<<<<<< HEAD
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
=======
    return SizedBox(
      width: 315.w,
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 20.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text(
              title,
              textAlign: TextAlign.center,
              style: AppTextStyle.bold700Size32,
            ),
            SizedBox(height: 8.h),
            Text(
              subTitle,
              textAlign: TextAlign.center,
              style: AppTextStyle.regular400Size16,
            ),
          ],
        ),
>>>>>>> e77e7802bc64e3455c34de741c90c2295b31d697
      ),
    );
  }
}
