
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