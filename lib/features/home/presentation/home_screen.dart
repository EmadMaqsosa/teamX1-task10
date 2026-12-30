import 'package:flutter/cupertino.dart' show CupertinoIcons;
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../core/ui.dart';
import '../../../core/widgets.dart';
import '../../../core/services/api_service.dart';
import '../../../features/data/store.dart';

<<<<<<< HEAD
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});
  @override
  State<HomeScreen> createState() => _State();
}

class _State extends State<HomeScreen> {
  @override
  void initState() {
    super.initState();
    store.load();
  }
  late final _products = ApiService.products();
  String? _category;
  int _tab = 0;

  Widget _nav(IconData icon, int tab) => IconButton(
      onPressed: tab == 0 ? () => setState(() => _tab = 0) : null,
      icon: Icon(icon, color: _tab == tab ? AppColors.green : AppColors.grey));

  Widget _link(IconData icon) => IconButton(onPressed: () => ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('This section will be connected to the team screen.'))), icon: Icon(icon, color: AppColors.grey));

  Widget _explore() => SafeArea(
        child: AsyncView(_products, (data) {
            final items = data.where((p) => _category == null || p.category == _category).toList();
            return Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 1240),
                child: ListView(padding: EdgeInsets.symmetric(horizontal: boxPadding(context), vertical: 20), children: [
              Row(children: [
                Builder(builder: (c) => GestureDetector(
                  onTap: () => Scaffold.of(c).openDrawer(),
                  child: SizedBox.square(dimension: 40.r, child: Column(mainAxisAlignment: MainAxisAlignment.center, crossAxisAlignment: CrossAxisAlignment.start, children: [
                    for (final (left, width, color) in const [(8.0, 18.0, AppColors.dark), (0.0, 26.0, AppColors.dark), (0.0, 12.0, Colors.blue)])
                      Container(margin: EdgeInsets.only(left: left, bottom: 4), width: width, height: 2.5, color: color),
                  ])),
                )),
                Expanded(child: Text('Explore', textAlign: TextAlign.center, style: raleway(25, w: FontWeight.w700))),
                Badge(smallSize: 9, child: const CircleBtn(CupertinoIcons.bag)),
              ]),
              SizedBox(height: 16.h),
              Row(children: [
                Expanded(child: SearchField('Looking for ......', onTap: () => _showSearch(context))),
                SizedBox(width: 12.w),
                const CircleBtn(CupertinoIcons.slider_horizontal_3, color: AppColors.green, iconColor: Colors.white),
              ]),
              SizedBox(height: 20.h),
              Text('Select Category', style: raleway(16)),
              SizedBox(height: 12.h),
              LayoutBuilder(builder: (_, box) {
                const categories = [('man', "men's clothing"), ('woman', "women's clothing"), ('child', 'child'), ('accessories', 'jewelery'), ('electronics', 'electronics')];
                final width = (box.maxWidth / categories.length).clamp(96.w, double.infinity);
                return SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(children: [
                    for (final (label, value) in categories)
                      GestureDetector(
                        onTap: () => setState(() => _category = _category == value ? null : value),
                        child: Container(
                          width: width - 10.w,
                          height: 40.h,
                          margin: EdgeInsets.symmetric(horizontal: 5.w),
                          alignment: Alignment.center,
                          decoration: card.copyWith(color: _category == value ? AppColors.green : null),
                          child: Text(label, style: raleway(12)),
                        ),
                      ),
                  ]),
                );
              }),
              SizedBox(height: 20.h),
              Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                Text('Popular Products', style: raleway(16)),
                TextButton(onPressed: () => open(context, ProductsScreen(data)), child: Text('See all', style: poppins(12, c: AppColors.green))),
              ]),
              SizedBox(height: 12.h),
              LayoutBuilder(builder: (_, box) {
                final available = box.maxWidth;
                final count = available < 420 ? 2 : available < 700 ? 3 : available < 980 ? 4 : 5;
                final visibleItems = items.take(count).toList();
                final ratio = available < 420 ? .62 : available < 700 ? .68 : .72;
                return GridView.builder(
                  itemCount: visibleItems.length,
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: count,
                    crossAxisSpacing: 12,
                    mainAxisSpacing: 12,
                    childAspectRatio: ratio,
                  ),
                  itemBuilder: (_, index) => ProductCard(visibleItems[index]),
                );
              }),
              SizedBox(height: 20.h),
              Text('New Arrivals', style: raleway(16)),
              Container(
                height: 95.h,
                margin: EdgeInsets.only(top: 12.h),
                padding: EdgeInsets.symmetric(horizontal: 24.w),
                decoration: card,
                child: Row(children: [
                  Expanded(
                    child: FittedBox(
                      fit: BoxFit.scaleDown,
                      alignment: Alignment.centerLeft,
                      child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.start, children: [
                      Text('Summer Sale', style: raleway(12)),
                      Text('15% OFF', style: raleway(32, c: const Color(0xFF674DC5), w: FontWeight.w900)),
                    ])),
                  ),
                  NetImage(data.first.image, width: 90.w, height: 75.h),
                ]),
              ),
            ]),
              ),
            );
          },
        ),
      );

  @override
  Widget build(BuildContext context) => Scaffold(
        backgroundColor: AppColors.light,
        drawer: const _ShopDrawer(),
        body: _tab == 0 ? _explore() : _FavoritesTab(onBack: () => setState(() => _tab = 0)),
        bottomNavigationBar: SafeArea(
          child: SizedBox(
            height: MediaQuery.sizeOf(context).width >= 700 ? 88 : 82,
            child: Stack(children: [
              Positioned.fill(child: CustomPaint(painter: _NavShape())),
              Positioned.fill(
                child: SizedBox.expand(
                  child: Stack(children: [
                    for (final (x, button) in [
                      (.05, _nav(CupertinoIcons.house, 0)),
                      (.25, _nav(CupertinoIcons.heart, 1)),
                      (.75, _link(CupertinoIcons.bell)),
                      (.95, _link(CupertinoIcons.person)),
                    ])
                      Align(alignment: FractionalOffset(x, .7), child: button),
                  ]),
                ),
              ),
              Align(
                alignment: Alignment.topCenter,
                child: SizedBox.square(
                  dimension: MediaQuery.sizeOf(context).width >= 700 ? 58 : 54,
                  child: FloatingActionButton(
                    shape: const CircleBorder(),
                    backgroundColor: AppColors.green,
                    onPressed: null,
                    child: const Icon(CupertinoIcons.bag, color: Colors.white),
                  ),
                ),
              ),
            ]),
          ),
        ),
      );
}

class _NavShape extends CustomPainter {
  @override
  void paint(Canvas canvas, Size s) {
    final c = s.width / 2;
    final path = Path()
      ..moveTo(0, 10)
      ..quadraticBezierTo(c * .25, 32, c - 58, 34)
      ..cubicTo(c - 30, 34, c - 48, 76, c, 76)
      ..cubicTo(c + 48, 76, c + 30, 34, c + 58, 34)
      ..quadraticBezierTo(c * 1.75, 32, s.width, 10)
      ..lineTo(s.width, s.height)
      ..lineTo(0, s.height)
      ..close();
    canvas.drawShadow(path, Colors.black26, 4, false);
    canvas.drawPath(path, Paint()..color = Colors.white);
  }

  @override
  bool shouldRepaint(_NavShape old) => false;
}

class ProductsScreen extends StatelessWidget {
  const ProductsScreen(this.items, {super.key});
  final List<Product> items;
  @override
  Widget build(BuildContext context) => Scaffold(
        backgroundColor: AppColors.light,
        appBar: header(context, 'Shop'),
        body: ProductGrid(items),
      );
}


void _showSearch(BuildContext context) {
  final controller = TextEditingController();
  showDialog<void>(context: context, builder: (dialogContext) => AlertDialog(
    title: const Text('Search products'),
    content: TextField(controller: controller, autofocus: true, decoration: const InputDecoration(hintText: 'Product name')),
    actions: [TextButton(onPressed: () => Navigator.pop(dialogContext), child: const Text('Close'))],
  ));
}

class _FavoritesTab extends StatelessWidget {
  const _FavoritesTab({required this.onBack});
  final VoidCallback onBack;
  @override
  Widget build(BuildContext context) => Scaffold(
    backgroundColor: AppColors.light,
    appBar: header(context, 'Favourite', const CircleBtn(CupertinoIcons.heart), onBack),
    body: ListenableBuilder(listenable: store, builder: (_, __) => store.favorites.isEmpty
      ? const Center(child: Text('No favorite products yet'))
      : ProductGrid(store.favorites.values, dots: true)),
  );
}

class _ShopDrawer extends StatelessWidget {
  const _ShopDrawer();
  @override
  Widget build(BuildContext context) => Drawer(
    backgroundColor: AppColors.dark,
    child: SafeArea(child: ListView(padding: const EdgeInsets.all(20), children: [
      Align(alignment: Alignment.centerRight, child: IconButton(onPressed: () => Navigator.pop(context), icon: const Icon(Icons.close, color: Colors.white))),
      const SizedBox(height: 24),
      Text('Byte Boutique', style: raleway(22, c: Colors.white, w: FontWeight.w700)),
      const SizedBox(height: 24),
      for (final label in ['Explore', 'My Cart', 'Favorites', 'Notifications', 'Profile'])
        ListTile(title: Text(label, style: raleway(16, c: Colors.white)), onTap: () {
          Navigator.pop(context);
        }),
    ])),
  );
}

double boxPadding(BuildContext context) { final w = MediaQuery.sizeOf(context).width; return w >= 900 ? 32 : w >= 600 ? 24 : 20; }
=======
import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Text("hhhhhhhhhhhhhh"),
    );
  }
}
>>>>>>> e77e7802bc64e3455c34de741c90c2295b31d697
