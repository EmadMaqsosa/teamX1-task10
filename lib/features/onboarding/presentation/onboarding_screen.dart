import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../core/responsive.dart';

const _pages = [
  ('WELLCOME TO\nBYTE BOUTIQUE', ''),
  (
    'Let’s Start Journey',
    'Smart, Gorgeous & Fashionable\nCollection Explor Now'
  ),
  (
    'You Have The\nPower To',
    'There Are Many Beautiful And Attractive\nPlants To Your Room'
  ),
];

const _button = Color(0xFFECECEC);
const _dark = Color(0xFF282828);
const _green = Color(0xFF34C759);

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key, required this.next});

  final Widget next;

  static const _seenKey = 'onboarding';
  static Future<bool> seen() async =>
      (await SharedPreferences.getInstance()).getBool(_seenKey) ?? false;
  @override
  State<OnboardingScreen> createState() => _State();
}

class _State extends State<OnboardingScreen> {
  final _controller = PageController();
  int _index = 0;

  Future<void> _next() async {
    if (_index < _pages.length - 1) {
      _controller.nextPage(
          duration: const Duration(milliseconds: 300), curve: Curves.ease);
      return;
    }
    await (await SharedPreferences.getInstance())
        .setBool(OnboardingScreen._seenKey, true);
    if (mounted) {
      Navigator.pushReplacement(
          context, MaterialPageRoute(builder: (_) => widget.next));
    }
  }

  List<Widget> _doodles(int page, BoxConstraints box, double k) {
    Widget doodle(String name,
            {required double left,
            required double top,
            required double width,
            double opacity = 1,
            bool underTitle = false}) =>
        Positioned(

          left: underTitle
              ? box.maxWidth / 2 + (left - 187.5) * k
              : left * box.maxWidth / 375,
          top: underTitle
              ? 330 * box.maxHeight / 812 + (top - 330) * k
              : top * box.maxHeight / 812,
          child: Opacity(
              opacity: opacity,
              child: SvgPicture.asset('assets/images/$name.svg',
                  width: width * k)),
        );

    return switch (page) {
      0 => [
          doodle('sparkle', left: 57, top: 107, width: 27),
          doodle('smile', left: 260, top: 169, width: 45, opacity: 0.5),
          doodle('squiggle', left: 113, top: 425, width: 134, underTitle: true),
          doodle('branch', left: 243, top: 554, width: 103, opacity: 0.5),
          doodle('flourish', left: 27, top: 621, width: 83, opacity: 0.5),
        ],
      1 => [
          doodle('branch', left: 24, top: 115, width: 103, opacity: 0.8),
          doodle('smile', left: 306, top: 113, width: 45, opacity: 0.75),
        ],
      _ => [doodle('smile', left: 51, top: 106, width: 77, opacity: 0.75)],
    };
  }

  Widget _at(double top, Widget child) =>
      Positioned(top: top, left: 0, right: 0, child: child);

  @override
  Widget build(BuildContext context) => Scaffold(
        backgroundColor: _dark,
        body: PageView(
          controller: _controller,
          onPageChanged: (i) => setState(() => _index = i),
          children: [
            for (final (page, (title, body)) in _pages.indexed)
              LayoutBuilder(builder: (_, box) {
                final y = box.maxHeight / 812;
                final k = screenScale(box);
                return Stack(children: [
                  ..._doodles(page, box, k),
                  _at(
                      (page == 0 ? 330 : 334) * y,
                      Text(title,
                          textAlign: TextAlign.center,
                          style: GoogleFonts.raleway(
                              fontSize: (page == 0 ? 30 : 34) * k,
                              height: page == 0 ? 1.17 : 1.3,
                              fontWeight:
                                  page == 0 ? FontWeight.w800 : FontWeight.w700,
                              color: _button))),
                  _at(
                      (page == 1 ? 448 : 450) * y,
                      Text(body,
                          textAlign: TextAlign.center,
                          style: GoogleFonts.poppins(
                              fontSize: 16 * k, height: 1.5, color: _button))),
                  _at(
                      574 * y,
                      Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            for (var i = 0; i < _pages.length; i++)
                              Container(
                                  width: (i == page ? 42 : 28) * k,
                                  height: 5 * k,
                                  margin:
                                      const EdgeInsets.symmetric(horizontal: 5),
                                  decoration: BoxDecoration(
                                      color: i == page ? Colors.white : _green,
                                      borderRadius: BorderRadius.circular(5))),
                          ])),
                  Positioned(
                    top: 736 * y,
                    left: 20,
                    right: 20,
                    height: 50 * k,
                    child: Center(
                        child: ConstrainedBox(
                            constraints: const BoxConstraints(maxWidth: 400),
                            child: SizedBox.expand(
                                child: FilledButton(
                              onPressed: _next,
                              style: FilledButton.styleFrom(
                                  backgroundColor: _button,
                                  shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(13))),
                              child: Text(page == 0 ? 'Get Started' : 'Next',
                                  style: GoogleFonts.raleway(
                                      fontSize: 14 * k,
                                      fontWeight: FontWeight.w600,
                                      color: _dark)),
                            )))),
                  ),
                ]);
              }),
          ],
        ),
      );
}
