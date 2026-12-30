
// import 'package:task10/core/responsive.dart';
// import 'package:task10/core/utils/app_colors.dart';
// import 'package:task10/core/utils/app_text_style.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';

// class CustomButton extends StatelessWidget {
//   const CustomButton({super.key,required this.onTap, required this.text,   this.isLoading = false});

//    final VoidCallback? onTap;
//    final String text;
//      final bool isLoading;

//   @override
//   Widget build(BuildContext context) {
 
//     return InkWell(
//       onTap: onTap,
    
//     final scale = screenScale(constraints);
      
//      return Container(
//         width: double.infinity,
//         height: 50*scale,
//         decoration: BoxDecoration(
//           borderRadius: BorderRadius.circular(14.r),
//           color: isLoading
//               ? Colors.grey
//               : AppColor.primaryColor,
//         ),
//         child: Center(
//           child: isLoading
//               ?  SizedBox(
//                   width: 23.w,
//                   height: 23.h,
//                   child: CircularProgressIndicator(
//                     color: AppColor.white,
//                     strokeWidth: 2.5,
//                   ),
//                 )
//               : Text(
//                   text,
//                   style:  AppTextStyle.semibold600Size14.copyWith(color: AppColor.white)
//                   ),
//                 ),
//       );
//     );
//   }
// }  
import 'package:task10/core/responsive.dart';
import 'package:task10/core/utils/app_colors.dart';
import 'package:task10/core/utils/app_text_style.dart';
import 'package:flutter/material.dart';

class CustomButton extends StatelessWidget {
  const CustomButton({
    super.key,
    required this.onTap,
    required this.text,
    this.isLoading = false,
  });

  final VoidCallback? onTap;
  final String text;
  final bool isLoading;

  @override
  Widget build(BuildContext context) {
      final size = MediaQuery.sizeOf(context);

    final k = screenScale(
      BoxConstraints.tight(size),
    );

        return InkWell(
          onTap: isLoading ? null : onTap,
          child: Container(
            width: double.infinity,
            height: 50 * k,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(14 * k),
              color: isLoading
                  ? Colors.grey
                  : AppColor.primaryColor,
            ),
            child: Center(
              child: isLoading
                  ? SizedBox(
                      width: 23 * k,
                      height: 23 * k,
                      child: CircularProgressIndicator(
                        color: AppColor.white,
                        strokeWidth: 2.5,
                      ),
                    )
                  : Text(
                      text,
                      style: AppTextStyle.semibold600Size14.copyWith(
                        fontSize: 14 * k,
                        color: AppColor.white,
                      ),
                    ),
            ),
          ),
    );
  }
}