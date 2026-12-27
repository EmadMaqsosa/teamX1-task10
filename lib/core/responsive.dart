import 'dart:math' as math;
import 'package:flutter/widgets.dart';

double screenScale(BoxConstraints box) =>
    math.min(math.min(box.maxWidth / 375, box.maxHeight / 720), 1.6);
