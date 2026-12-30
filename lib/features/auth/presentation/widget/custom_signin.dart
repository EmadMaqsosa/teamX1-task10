import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:task10/core/utils/app_colors.dart';
import 'package:task10/core/utils/app_text_style.dart';

<<<<<<< HEAD
class CustomSignin extends StatelessWidget {
  const CustomSignin({
    super.key,
    required this.title,
    required this.text,
    this.onTap,
  });

=======


class CustomSignin extends StatelessWidget {
   const CustomSignin( {
    super.key, required this.title, required this.text, this.onTap,
  });
>>>>>>> e77e7802bc64e3455c34de741c90c2295b31d697
  final String title;
  final String text;
  final void Function()? onTap;

  @override
<<<<<<< HEAD
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 4, bottom: 8),
      child: Center(
        child: RichText(
          textAlign: TextAlign.center,
          text: TextSpan(
            children: [
              TextSpan(
                text: title,
                style: AppTextStyle.medium500Size16.copyWith(
                  color: AppColor.hintColor,
                  fontSize: 14,
                ),
              ),
              TextSpan(
                text: text,
                style: AppTextStyle.medium500Size16.copyWith(fontSize: 14),
                recognizer: TapGestureRecognizer()..onTap = onTap,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
=======
 @override
Widget build(BuildContext context) {
  return Padding(
    padding: const EdgeInsets.only(top: 40, bottom: 15),
    child: Center(
      child: RichText(
        textAlign: TextAlign.center,
        text: TextSpan(
          children: [
            TextSpan(
              text: title,
              style: AppTextStyle.medium500Size16.copyWith(
                color: AppColor.hintColor,
              ),
            ),
            TextSpan(
              text: text,
              style: AppTextStyle.medium500Size16,
              recognizer: TapGestureRecognizer()..onTap = onTap,
            ),
          ],
        ),
      ),
    ),
  );
}}
>>>>>>> e77e7802bc64e3455c34de741c90c2295b31d697
