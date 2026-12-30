import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

abstract class AppColors {
  static const dark = Color(0xFF282828), green = Color(0xFF34C759),
      light = Color(0xFFF7F7F9), button = Color(0xFFECECEC), grey = Color(0xFF707B81);
}

double _fontSize(double base) => base;

TextStyle raleway(double s, {Color c = AppColors.dark, FontWeight w = FontWeight.w500}) =>
    GoogleFonts.raleway(fontSize: _fontSize(s), color: c, fontWeight: w);
TextStyle poppins(double s, {Color c = AppColors.grey}) =>
    GoogleFonts.poppins(fontSize: _fontSize(s), color: c);

class AppButton extends StatelessWidget {
  static const maxWidth = 400.0;
  const AppButton(this.text, {super.key, required this.onTap, this.color = AppColors.green, this.textColor = Colors.white, this.icon});
  final Widget? icon;
  final String text;
  final VoidCallback? onTap;
  final Color color, textColor;

  @override
  Widget build(BuildContext context) => Center(
        heightFactor: 1,
        child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: maxWidth),
        child: SizedBox(
        width: double.infinity,
        height: 50.h,
        child: FilledButton(
          onPressed: onTap,
          style: FilledButton.styleFrom(
              backgroundColor: color,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14.r))),
          child: Row(mainAxisAlignment: MainAxisAlignment.center, children: [
            if (icon != null) ...[icon!, SizedBox(width: 12.w)],
            Text(text, style: raleway(14, c: textColor, w: FontWeight.w600)),
          ]),
        ),
      )));
}

class GoogleLogo extends StatelessWidget {
  const GoogleLogo({super.key});
  @override
  Widget build(BuildContext context) => CustomPaint(size: Size.square(20.r), painter: _G());
}

class _G extends CustomPainter {
  @override
  void paint(Canvas canvas, Size s) {
    final r = (Offset.zero & s).deflate(s.width * .1);
    Paint p(int c) => Paint()..color = Color(c)..style = PaintingStyle.stroke..strokeWidth = s.width * .2;
    canvas.drawArc(r, -2.6, 1.85, false, p(0xFFEA4335));
    canvas.drawArc(r, 2.55, 1.13, false, p(0xFFFBBC05));
    canvas.drawArc(r, .75, 1.8, false, p(0xFF34A853));
    canvas.drawArc(r, 0, .75, false, p(0xFF4285F4));
    canvas.drawLine(s.center(Offset.zero), Offset(s.width, s.height / 2), p(0xFF4285F4));
  }

  @override
  bool shouldRepaint(_G old) => false;
}
