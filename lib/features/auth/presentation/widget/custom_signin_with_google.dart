<<<<<<< HEAD
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
=======

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:task10/core/responsive.dart';
>>>>>>> e77e7802bc64e3455c34de741c90c2295b31d697
import 'package:task10/core/utils/app_colors.dart';
import 'package:task10/core/utils/app_text_style.dart';

class CustomSigninWithGoogle extends StatelessWidget {
  const CustomSigninWithGoogle({
<<<<<<< HEAD
    super.key,
    required this.text,
  });

  final String text;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 50,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(14),
        color: AppColor.backgrondColor,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SvgPicture.asset('assets/images/google.svg', width: 22, height: 22),
          const SizedBox(width: 14),
          Flexible(
            child: Text(
              text,
              overflow: TextOverflow.ellipsis,
              style: AppTextStyle.semibold600Size14.copyWith(fontSize: 14),
            ),
          ),
        ],
      ),
    );
  }
}
=======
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
>>>>>>> e77e7802bc64e3455c34de741c90c2295b31d697
