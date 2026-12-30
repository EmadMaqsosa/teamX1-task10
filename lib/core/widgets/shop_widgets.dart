import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:task10/core/utils/app_colors.dart';
import 'package:task10/features/data/models/product_model.dart';
import 'package:task10/features/data/models/store.dart';
import 'package:task10/features/details/presentation/details_screen.dart';

String money(double value) => '\$${value.toStringAsFixed(2)}';

class ProductImage extends StatelessWidget {
  const ProductImage(this.url, {super.key, this.fit = BoxFit.contain});
  final String url;
  final BoxFit fit;
  @override
  Widget build(BuildContext context) => Image.network(
    url,
    fit: fit,
    errorBuilder: (_, __, ___) => const Center(child: Icon(Icons.image_not_supported_outlined, color: Colors.grey, size: 34)),
    loadingBuilder: (context, child, progress) => progress == null ? child : const Center(child: CircularProgressIndicator(strokeWidth: 2)),
  );
}

class ProductCard extends StatelessWidget {
  const ProductCard({super.key, required this.product});
  final Product product;

  @override
  Widget build(BuildContext context) => LayoutBuilder(builder: (context, constraints) {
    final compact = constraints.maxWidth < 145;
    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(19.r),
      child: InkWell(
        borderRadius: BorderRadius.circular(19.r),
        onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => DetailsScreen(product))),
        child: Container(
          decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(19.r), border: Border.all(color: const Color(0xffF0F0F0), width: .7)),
          clipBehavior: Clip.antiAlias,
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Expanded(flex: 6, child: Stack(children: [
              Positioned.fill(child: Padding(padding: EdgeInsets.fromLTRB(compact ? 7 : 13, 10, compact ? 7 : 13, 5), child: ProductImage(product.image))),
              Positioned(left: 7, top: 7, child: AnimatedBuilder(animation: store, builder: (_, __) => InkWell(
                onTap: () => store.toggleFavorite(product),
                customBorder: const CircleBorder(),
                child: Padding(padding: const EdgeInsets.all(3), child: Icon(store.isFavorite(product.id) ? Icons.favorite : Icons.favorite_border, size: compact ? 19 : 22, color: store.isFavorite(product.id) ? const Color(0xffF16F68) : AppColor.textColor)),
              ))),
            ])),
            Padding(
              padding: EdgeInsets.fromLTRB(compact ? 9 : 12, 2, compact ? 9 : 12, compact ? 8 : 10),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisSize: MainAxisSize.min, children: [
                Text('BEST SELLER', maxLines: 1, style: TextStyle(color: const Color(0xff65B98B), fontFamily: 'Raleway', fontSize: compact ? 9 : 11, fontWeight: FontWeight.w700)),
                SizedBox(height: 5.h),
                Text(product.title, maxLines: 1, overflow: TextOverflow.ellipsis, style: TextStyle(fontFamily: 'Raleway', fontSize: compact ? 11 : 13, color: AppColor.textColor, fontWeight: FontWeight.w500)),
                SizedBox(height: 7.h),
                Row(children: [
                  Expanded(child: FittedBox(alignment: Alignment.centerLeft, fit: BoxFit.scaleDown, child: Text(money(product.price), style: TextStyle(fontFamily: 'Raleway', fontSize: compact ? 13 : 16, fontWeight: FontWeight.w800, color: Colors.black)))),
                  InkWell(
                    onTap: () => store.add(product),
                    borderRadius: BorderRadius.only(topLeft: Radius.circular(13.r), bottomRight: Radius.circular(18.r)),
                    child: Container(width: compact ? 30.r : 36.r, height: compact ? 30.r : 36.r, decoration: BoxDecoration(color: AppColor.primaryColor, borderRadius: BorderRadius.only(topLeft: Radius.circular(13.r), bottomRight: Radius.circular(18.r))), child: Icon(Icons.add, color: Colors.white, size: compact ? 20 : 24)),
                  ),
                ]),
              ]),
            ),
          ]),
        ),
      ),
    );
  });
}

class ShopSearchField extends StatelessWidget {
  const ShopSearchField({super.key, required this.controller, this.onChanged, this.height = 52});
  final TextEditingController controller;
  final ValueChanged<String>? onChanged;
  final double height;
  @override
  Widget build(BuildContext context) => Container(
    height: height.h,
    padding: EdgeInsets.symmetric(horizontal: 16.w),
    decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(17.r)),
    child: Row(children: [
      const Icon(Icons.search, color: Color(0xff777777), size: 24),
      SizedBox(width: 12.w),
      Expanded(child: TextField(controller: controller, onChanged: onChanged, style: TextStyle(fontFamily: 'Raleway', fontSize: 14.sp), decoration: const InputDecoration(hintText: 'Looking for ......', hintStyle: TextStyle(color: Color(0xff777777)), border: InputBorder.none, isDense: true))),
    ]),
  );
}
