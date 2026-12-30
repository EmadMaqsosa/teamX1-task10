

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:task10/core/responsive.dart';
import 'package:task10/core/utils/app_colors.dart';
import 'package:task10/core/utils/app_text_style.dart';
import 'package:task10/features/favorites/presentation/widget/favorite_product_card.dart';

class FavoriteScreen extends StatelessWidget {
  const FavoriteScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final products = [
      {
        'image': 'assets/images/favorite.png',
        'price': '58.7',
      },
      {
        'image': 'assets/images/favorite.png',
        'price': '37.8',
    
      },
      {
        'image': 'assets/images/favorite.png',
        'price': '47.7',
      
      },
      {
        'image': 'assets/images/favorite.png',
        'price': '57.6',
        
      },
    ];
      final size = MediaQuery.sizeOf(context);

    final k = screenScale(
      BoxConstraints.tight(size),
    );

    return Scaffold(
      backgroundColor: AppColor.backColor,
      appBar: AppBar(
        backgroundColor: AppColor.backColor,
        title:   Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  CircleAvatar(
                    backgroundColor:AppColor.white ,
                    radius: 22*k,
                    child: IconButton(
                      onPressed: () { Navigator.pop(context);},
                      icon: const Icon(Icons.arrow_back_ios_new_rounded),
                      iconSize: 15*k,
                      color: AppColor.textColor,
                    ),
                  ),
                  Text(
                    'Favourite',
                    style:AppTextStyle.semibold600Size14.copyWith(fontSize: 16*k)
                    
                  ),
                  
                  CircleAvatar(
                    backgroundColor:AppColor.white ,
                    radius: 22*k,
                    child: SvgPicture.asset("assets/images/heart.svg",width: 20*k,height: 20*k,)
                  ),
      
                ],
              ),
      ),
      body: Padding(
        padding: EdgeInsets.only(left: 18*k,top: 28*k, right: 17*k),
        child: Column(
          children: [
Expanded(
  child: LayoutBuilder(
    builder: (context, constraints) {
      int crossAxisCount;

      if (constraints.maxWidth < 600) {
        crossAxisCount = 2;
      } else if (constraints.maxWidth < 1000) {
        crossAxisCount = 3;
      } else {
        crossAxisCount = 4;
      }
              return GridView.builder(
                itemCount: products.length,
                physics: const BouncingScrollPhysics(),
                gridDelegate:
                    SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: crossAxisCount,
                  crossAxisSpacing: 21*k,
                  mainAxisSpacing: 20*k,
                  childAspectRatio: 0.78,
                ),
                itemBuilder: (context, index) {
                  final product = products[index];
      
                  return FavoriteProductCard(
                     index: index,
                    image: product['image'] as String,
                    price: product['price'] as String,
                 
                  );
                },
              );})
            ),
          ],
        ),
      ),
    );
  }
}
