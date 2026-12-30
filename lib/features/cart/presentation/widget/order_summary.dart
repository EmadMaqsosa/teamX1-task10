
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:task10/core/responsive.dart';
import 'package:task10/core/utils/app_colors.dart';
import 'package:task10/core/utils/app_text_style.dart';
import 'package:task10/core/widgets/custom_button.dart';

class OrderSummary extends StatelessWidget {
  const OrderSummary({
    super.key,
    required this.subtotal,
    required this.delivery,
    required this.onCheckout,
  });

  final double subtotal;
  final double delivery;
  final VoidCallback onCheckout;

  @override
  Widget build(BuildContext context) {
      final size = MediaQuery.sizeOf(context);

    final k = screenScale(
      BoxConstraints.tight(size),
    );
    final total = subtotal + delivery;

    return Container(
      height: 258*k,
      padding: EdgeInsets.only(
        left: 20*k,
        right: 20*k,
        top: 34*k,
        bottom: 32*k,
      ),
        color: AppColor.white,
      child: SafeArea(
        top: false,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            _buildRow('Subtotal', subtotal),
            SizedBox(height: 8*k),

            _buildRow('Delivery', delivery),
            SizedBox(height: 16*k),

          SizedBox(
  width: double.infinity,
  child: Row(
    children: List.generate(
      30,
      (index) => Expanded(
        child: Container(
          height: 1 * k,
          color: index.isEven
              ? Colors.grey.shade300
              : Colors.transparent,
        ),
      ),
    ),
  ),
),

            SizedBox(height: 16*k),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Total Cost',
                  style: AppTextStyle.medium500Size16,
                ),
                Text(
                  '\$${total.toStringAsFixed(2)}',
                  style: AppTextStyle.medium500Size16.copyWith(
                    color: AppColor.primaryColor,
                  ),
                ),
              ],
            ),

            SizedBox(height: 32*k),

           CustomButton(onTap: onCheckout, text: "Checkout")
          ],
        ),
      ),
    );
  }

  Widget _buildRow(String title, double price) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: AppTextStyle.medium500Size16.copyWith(
            color: AppColor.subtitleColor,
          ),
        ),
        Text(
          '\$${price.toStringAsFixed(2)}',
          style: AppTextStyle.medium500poppins16.copyWith(color: AppColor.priceColor),
        ),
      ],
    );
  }
}
