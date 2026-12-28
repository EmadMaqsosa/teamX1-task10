
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:task10/core/utils/app_colors.dart';

class StartAuthScreen extends StatelessWidget {
  const StartAuthScreen({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return CircleAvatar(
      radius: 22.r,
      backgroundColor:AppColor.backgrondColor ,
      child: IconButton(onPressed:(){}, icon:Icon( Icons.arrow_back_ios_new_rounded,size: 10,)));
  }
}