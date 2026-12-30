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
