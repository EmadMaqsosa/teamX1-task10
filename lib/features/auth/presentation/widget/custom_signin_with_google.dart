
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:task10/core/responsive.dart';
import 'package:task10/core/utils/app_colors.dart';
import 'package:task10/core/utils/app_text_style.dart';

class CustomSigninWithGoogle extends StatelessWidget {
  const CustomSigninWithGoogle({
    super.key, required this.text,
  });
final String text;
  @override
  Widget build(BuildContext context) {
   final size = MediaQuery.sizeOf(context);

    final k = screenScale(
      BoxConstraints.tight(size),
    );

    return Container(
            width: double.infinity,
            height: 50*k,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(14*k),
              color: AppColor.backColor
            ),
            child:Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
              SvgPicture.asset("assets/images/google.svg",width:22*k, height: 22*k),
              SizedBox(width: 14*k,),
              
               Text(text,
                      
                      style:  AppTextStyle.semibold600Size14
                      )]),
                    );
  }
}