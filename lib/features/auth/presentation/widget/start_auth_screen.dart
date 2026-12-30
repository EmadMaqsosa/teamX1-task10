<<<<<<< HEAD
import 'package:flutter/material.dart';
import 'package:task10/core/utils/app_colors.dart';

class StartAuthScreen extends StatelessWidget {
  const StartAuthScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return CircleAvatar(
      radius: 22,
      backgroundColor: AppColor.backgrondColor,
      child: IconButton(
        onPressed: () {
          if (Navigator.canPop(context)) Navigator.pop(context);
        },
        icon: const Icon(Icons.arrow_back_ios_new_rounded, size: 16),
      ),
    );
  }
}
=======

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:task10/core/responsive.dart';
import 'package:task10/core/utils/app_colors.dart';

class StartAuthScreen extends StatelessWidget {
  const StartAuthScreen({
    super.key,
     this.isLogin = false,
  });
final bool isLogin;
  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);

    final k = screenScale(
      BoxConstraints.tight(size),
    );
    return CircleAvatar(
      radius: 22*k,
      backgroundColor:AppColor.backColor ,
      child: Center(
        child: IconButton(
          padding: EdgeInsets.zero,
                 onPressed: () {
          if (isLogin) {
            SystemNavigator.pop();
          } else {
            Navigator.maybePop(context);
          }
        },
 icon:Icon( Icons.arrow_back_ios_new_rounded,size: 10*k,
        color: AppColor.textColor,)),
      ));
  }
}
>>>>>>> e77e7802bc64e3455c34de741c90c2295b31d697
