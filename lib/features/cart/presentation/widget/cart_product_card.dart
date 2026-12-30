
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:task10/core/responsive.dart';
import 'package:task10/core/utils/app_colors.dart';
import 'package:task10/core/utils/app_text_style.dart';

class CartProductCard extends StatefulWidget {
  const CartProductCard({
    super.key,
    required this.id,
    required this.image,
    required this.title,
    required this.price,
    required this.quantity,
    required this.onIncrease,
    required this.onDecrease,
    required this.onDelete,
  });

  final int id;
  final String image;
  final String title;
  final String price;
  final int quantity;

  final VoidCallback onIncrease;
  final VoidCallback onDecrease;
  final VoidCallback onDelete;

  @override
  State<CartProductCard> createState() => _CartProductCardState();
}

class _CartProductCardState extends State<CartProductCard> {
  double offset = 0;

  static const double quantityAndDeleteWidth = 58;

  

  void closeCard() {
    setState(() {
      offset = 0;
    });
  }

  @override
  Widget build(BuildContext context) {
      final size = MediaQuery.sizeOf(context);

    final k = screenScale(
      BoxConstraints.tight(size),
    );
    return SizedBox(
      height: 104*k,
      child: Stack(
        children: [
          Positioned(
            left: 0,
            top: 0,
            bottom: 0,
            width: quantityAndDeleteWidth*k,
        
            child: Container(
              padding: EdgeInsets.only(left: 22*k,bottom: 14*k, right: 22*k,top: 14*k),
              decoration: BoxDecoration(
                color: AppColor.primaryColor,
                borderRadius: BorderRadius.circular(10*k),
              ),
              child: Column(
  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
  children: [
    GestureDetector(
      onTap: widget.onIncrease,
      child: Icon(
        Icons.add,
        color: AppColor.white,
        size: 20*k,
      ),
    ),

    Text(
      '${widget.quantity}',
      style: AppTextStyle.regular400Size14,
    ),

    GestureDetector(
      onTap: widget.onDecrease,
      child: Icon(
        Icons.remove,
        color: AppColor.white,
        size: 20*k,
      ),
    ),
  ],
),
            ),
          ),

          // Red delete action - revealed by swiping left
        Positioned(
  right: 0,
  top: 0,
  bottom: 0,
  width: quantityAndDeleteWidth*k,
  child: GestureDetector(
    onTap: widget.onDelete,
    child: Container(
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: Colors.red,
        borderRadius: BorderRadius.circular(10*k),
      ),
      child: SvgPicture.asset(
        "assets/images/delete.svg",
        width: 18*k,
        height: 20*k,
        fit: BoxFit.contain,
      ),
    ),
  ),
),

          // Product card
          Transform.translate(
            offset: Offset(offset, 0),
            child: GestureDetector(
              onHorizontalDragUpdate: (details) {
                setState(() {
                  offset += details.delta.dx;

                offset = offset.clamp(
  -(quantityAndDeleteWidth*k + 10*k),
  quantityAndDeleteWidth*k + 10*k,
);
                });
              },
              onHorizontalDragEnd: (details) {
                setState(() {
                 if (offset > 45*k) {
  offset = quantityAndDeleteWidth*k + 10*k;
} else if (offset < -35*k) {
  offset = -(quantityAndDeleteWidth*k + 10*k);
} else {
  offset = 0;
}
                });
              },
              child: Container(
                height: 104.h,
                padding: EdgeInsets.only(top: 9*k , left: 9*k,bottom: 10*k),
                decoration: BoxDecoration(
                  color: AppColor.white,
                  borderRadius: BorderRadius.circular(8*k),
                ),
                child: Row(
                  children: [
                    Container(
                      width: 87*k,
                      height: 85*k,
                      padding: EdgeInsets.only(left: 8*k,top: 8*k,right: 11*k,bottom: 9*k),
                      decoration: BoxDecoration(
                        color: AppColor.backColor,
                        borderRadius: BorderRadius.circular(16*k),
                      ),
                      child: Image.asset(
                        widget.image,
                        width: 69*k,
                        height: 69*k,
                      ),
                    ),

                    SizedBox(width: 30*k),

                    Expanded(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            widget.title,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: AppTextStyle.medium500Size16.copyWith(
                              fontSize: 13*k,
                              color: AppColor.textCardColor
                            ),
                          ),

                          SizedBox(height: 6*k),

                          Text(
                            '\$${widget.price}',
                            style: AppTextStyle.medium500Size14.copyWith(color: AppColor.textCardColor,)
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
