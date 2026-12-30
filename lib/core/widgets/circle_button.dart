import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:task10/core/utils/app_colors.dart';

class CircleButton extends StatelessWidget {
  const CircleButton(this.icon, {super.key, this.onTap, this.color = AppColor.white, this.iconColor = AppColor.textColor, this.size = 44});

  final IconData icon;
  final VoidCallback? onTap;
  final Color color, iconColor;
  final double size;

  @override
  Widget build(BuildContext context) => Material(
        color: color,
        shape: const CircleBorder(),
        child: InkWell(
          customBorder: const CircleBorder(),
          onTap: onTap,
          child: SizedBox.square(dimension: size.r, child: Icon(icon, color: iconColor, size: size.r / 2)),
        ),
      );
}
