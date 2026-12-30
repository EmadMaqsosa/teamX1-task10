import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../core/ui.dart';
import '../../../core/widgets.dart';
import '../../data/store.dart';
import '../../data/models/product_model.dart';

<<<<<<< HEAD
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
=======
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:task10/core/responsive.dart';
import 'package:task10/core/utils/app_colors.dart';
import 'package:task10/core/utils/app_text_style.dart';
import 'package:task10/features/cart/presentation/widget/cart_product_card.dart';
import 'package:task10/features/cart/presentation/widget/order_summary.dart';

List<Map<String, dynamic>> products = [
  {
    'id': 1,
    'image': 'assets/images/favorite.png',
    'title': 'Programmer T-shirt',
    'price': '584.95',
    'quantity': 1,
  },
  {
    'id': 2,
    'image': 'assets/images/favorite.png',
    'title': 'Programmer T-shirt',
    'price': '94.05',
    'quantity': 1,
  },
  {
    'id': 3,
    'image': 'assets/images/favorite.png',
    'title': 'Programmer T-shirt',
    'price': '74.95',
    'quantity': 1,
  },
];
class MyCartScreen extends StatefulWidget {
  const MyCartScreen({super.key});

  @override
  State<MyCartScreen> createState() => _MyCartScreenState();
}

class _MyCartScreenState extends State<MyCartScreen> {
  double get subtotal {
  return products.fold(0.0, (sum, product) {
    return sum +
        (double.parse(product['price']) * product['quantity']);
  });
}

double get delivery => 60.20;
  @override
Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);

    final k = screenScale(
      BoxConstraints.tight(size),
    );
  return Scaffold(
    backgroundColor: AppColor.backColor,
    appBar: AppBar(  backgroundColor: AppColor.backColor,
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
                  Spacer(),
                  Text(
                    'Favourite',
                    style:AppTextStyle.semibold600Size14.copyWith(fontSize: 16*k)
                    
                  ),
                  Spacer(),
                  SizedBox(width: 40*k,)])),
    body: CustomScrollView(
     slivers: [
    SliverToBoxAdapter(
      child: Padding(
        padding: EdgeInsets.all(16*k),
        child: 
           Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text("${products.length} item",style: AppTextStyle.medium500poppins16,),
              SizedBox(height: 8*k,),
              ListView.builder(
                  shrinkWrap: true,
  physics: const NeverScrollableScrollPhysics(),
                itemBuilder: 
                  (context, index) {
                    final product = products[index];
              
                    return Padding(
                      padding: EdgeInsets.only(bottom: 14*k),
                      child: CartProductCard(
                        key: ValueKey(product['id']),
                        id: product['id'],
                        image: product['image'],
                        title: product['title'],
                        price: product['price'],
                        quantity: product['quantity'],
              
                        onIncrease: () {
                          setState(() {
                            products[index]['quantity']++;
                          });
                        },
              
                        onDecrease: () {
                          if (product['quantity'] > 1) {
                            setState(() {
                              products[index]['quantity']--;
                            });
                          }
                        },
              
                        onDelete: () {
                          setState(() {
                            products.removeAt(index);
                          });
                        },
                      ),
                    );
                  },
                  itemCount: products.length,
                ),
     ]),
    ))],
          ),
          bottomNavigationBar: OrderSummary(
  subtotal: subtotal,
  delivery: delivery, onCheckout: () {  },
 
),
        );
}}
>>>>>>> e77e7802bc64e3455c34de741c90c2295b31d697
