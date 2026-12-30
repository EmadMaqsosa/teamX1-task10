import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../core/ui.dart';
import '../../../core/widgets.dart';
import '../../data/store.dart';
import '../../data/models/product_model.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
    backgroundColor: AppColors.light,
    appBar: header(context, 'My Cart'),
    body: ListenableBuilder(listenable: store, builder: (_, __) {
      if (store.cart.isEmpty) return const Center(child: Text('Your cart is empty'));
      return LayoutBuilder(builder: (context, constraints) {
        final wide = constraints.maxWidth >= 700;
        return Flex(direction: wide ? Axis.horizontal : Axis.vertical, children: [
          Expanded(child: ListView(padding: EdgeInsets.all(20.w), children: [
            for (final entry in store.cart.values)
              Padding(padding: EdgeInsets.only(bottom: 12.h), child: _CartItem(product: entry.$1, count: entry.$2)),
          ])),
          Container(width: wide ? 280 : double.infinity, padding: EdgeInsets.all(20.w), color: Colors.white, child: Column(mainAxisSize: MainAxisSize.min, children: [
            _total('Subtotal', store.subtotal),
            _total('Delivery', Store.delivery),
            const Divider(),
            _total('Total', store.subtotal + Store.delivery, AppColors.green),
            AppButton('Checkout', onTap: () => toast(context, 'Checkout is not connected yet')),
          ])),
        ]);
      });
    }),
  );

  Widget _total(String label, double amount, [Color color = AppColors.dark]) => Padding(
    padding: EdgeInsets.only(bottom: 10.h),
    child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
      Text(label, style: raleway(14, c: AppColors.grey)),
      Text(money(amount), style: poppins(14, c: color)),
    ]),
  );
}

class _CartItem extends StatelessWidget {
  const _CartItem({required this.product, required this.count});
  final Product product;
  final int count;
  @override
  Widget build(BuildContext context) => Container(
    padding: EdgeInsets.all(12.r), decoration: card,
    child: Row(children: [
      NetImage(product.image, width: 76.w, height: 76.w),
      SizedBox(width: 12.w),
      Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(product.title, maxLines: 2, overflow: TextOverflow.ellipsis, style: raleway(14)),
        Text(money(product.price), style: poppins(14, c: AppColors.dark)),
      ])),
      IconButton(onPressed: () => store.add(product, -1), icon: const Icon(CupertinoIcons.minus)),
      Text('$count'),
      IconButton(onPressed: () => store.add(product), icon: const Icon(CupertinoIcons.plus)),
      IconButton(onPressed: () => store.remove(product), icon: const Icon(CupertinoIcons.trash, color: Colors.red)),
    ]),
  );
}
