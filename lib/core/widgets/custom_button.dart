
import 'package:task10/core/utils/app_colors.dart';
import 'package:task10/core/utils/app_text_style.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomButton extends StatelessWidget {
  const CustomButton({super.key,required this.onTap, required this.text, this.height,  this.isLoading = false});

   final VoidCallback? onTap;
   final String text;
   final double? height;
     final bool isLoading;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        height: height?? 50.h,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(14.r),
          color: isLoading
              ? Colors.grey
              : AppColor.primaryColor,
        ),
        child: Center(
          child: isLoading
              ?  SizedBox(
                  width: 23,
                  height: 23,
                  child: CircularProgressIndicator(
                    color: AppColor.white,
                    strokeWidth: 2.5,
                  ),
                )
              : Text(
                  text,
                  style:  AppTextStyle.semibold600Size14.copyWith(color: AppColor.white)
                  ),
                ),
      ),
    );
  }
}