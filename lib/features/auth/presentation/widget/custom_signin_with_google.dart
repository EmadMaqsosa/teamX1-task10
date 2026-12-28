
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:task10/core/utils/app_colors.dart';
import 'package:task10/core/utils/app_text_style.dart';

class CustomSigninWithGoogle extends StatelessWidget {
  const CustomSigninWithGoogle({
    super.key, required this.text,
  });
final String text;
  @override
  Widget build(BuildContext context) {
    return Container(
            width: double.infinity,
            height: 50.h,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(14.r),
              color: AppColor.backgrondColor
            ),
            child:Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
              SvgPicture.asset("assets/images/google.svg",width:22.w, height: 22.h),
              SizedBox(width: 14.w,),
              
               Text(text,
                      
                      style:  AppTextStyle.semibold600Size14
                      )]),
                    );
  }
}