import 'package:flutter/cupertino.dart' show CupertinoIcons;
import 'package:flutter/material.dart';
import 'package:task10/core/functions/shoeSnackBar.dart';
import 'package:task10/core/widgets/circle_button.dart';

class BagButton extends StatelessWidget {
  const BagButton({super.key});

  @override
  Widget build(BuildContext context) => Badge(
        smallSize: 9,
        child: CircleButton(CupertinoIcons.bag, onTap: () => shoeSnackBar(context, 'Cart is coming soon')),
      );
}
