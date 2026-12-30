import 'package:flutter/cupertino.dart' show CupertinoIcons;
import 'package:flutter/material.dart';
import 'package:task10/core/utils/app_colors.dart';
import 'package:task10/core/widgets/circle_button.dart';

final favoriteIds = ValueNotifier<Set<int>>({});

class FavoriteButton extends StatelessWidget {
  const FavoriteButton(this.id, {super.key, this.color = AppColor.white});

  final int id;
  final Color color;

  @override
  Widget build(BuildContext context) => ValueListenableBuilder(
        valueListenable: favoriteIds,
        builder: (_, ids, __) {
          final liked = ids.contains(id);
          return CircleButton(
            liked ? CupertinoIcons.heart_fill : CupertinoIcons.heart,
            color: color,
            iconColor: liked ? AppColor.deleteColor : AppColor.textColor,
            onTap: () => favoriteIds.value = liked ? ({...ids}..remove(id)) : {...ids, id},
          );
        },
      );
}
