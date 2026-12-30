
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:task10/core/responsive.dart';
import 'package:task10/core/utils/app_colors.dart';
import 'package:task10/core/utils/app_text_style.dart';

class FavoriteProductCard extends StatelessWidget {
  const FavoriteProductCard({
    super.key,
    required this.image,
    required this.price,
    required this.index,
    this.title = 'Programmer T-shirt',
  });

  final String image;
  final String title;
  final String price;
  final int index;

  // Color groups
  static const List<Color> firstProduct = [
    AppColor.circleColorred,
    AppColor.circleColorindigo1,
  ];

  static const List<Color> secondProduct = [
    AppColor.circleColorindigo,
     AppColor.circleColorred,
  ];

  static const List<Color> thirdProduct = [
    AppColor.circleColorblue,
    AppColor.circleColorptrole,
  ];
  static const List<Color> fourthProduct = [
       AppColor.circleColorsky,
       AppColor.circleColoroil
  ];
  
  static List<Color> getColors(int index) {
    final colorLists = [
      firstProduct,
      secondProduct,
      thirdProduct,
      fourthProduct,
    ];

    return colorLists[index % colorLists.length];
  }

  @override
  Widget build(BuildContext context) {
      final size = MediaQuery.sizeOf(context);

    final k = screenScale(
      BoxConstraints.tight(size),
    );
    return Container(
      width: 159*k,
      height: 217*k,
      padding: EdgeInsets.only(
        top: 20*k,
        right: 14*k,
        bottom: 14*k,
        left: 14*k,
      ),
      decoration: BoxDecoration(
        color: AppColor.white,
        borderRadius: BorderRadius.circular(14*k),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Stack(
              clipBehavior: Clip.none,
              children: [
                Center(
                  child: Image.asset(
                    image,
                    width: 93*k,
                    height: 95*k,
                    fit: BoxFit.contain,
                  ),
                ),
                Positioned(
                  top: 0,
                  left: -4,
                  child: CircleAvatar(
                    backgroundColor: AppColor.backColor,
                    radius: 15*k,
                    child: SvgPicture.asset(
                      "assets/images/heart_red.svg",
                      width: 14*k,
                      height: 14*k,
                    ),
                  ),
                ),
              ],
            ),
          ),

          SizedBox(height: 16*k),

          Text(
            'BEST SELLER',
            style: AppTextStyle.medium500Size12,
          ),

          SizedBox(height: 4*k),

          Text(
            title,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: AppTextStyle.medium500Size16.copyWith(
              fontSize: 13*k,
            ),
          ),

          SizedBox(height: 12*k),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                '\$$price',
                style: AppTextStyle.medium500poppins16,
              ),

              Row(
                children: getColors(index).map((color) {
                  return Container(
                    margin: EdgeInsets.only(left: 10*k),
                    width: 16*k,
                    height: 16*k,
                    decoration: BoxDecoration(
                      color: color,
                      shape: BoxShape.circle,
                    ),
                  );
                }).toList(),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
