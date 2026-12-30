import 'package:flutter/cupertino.dart' show CupertinoIcons;
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../core/services/api_service.dart';
import '../../../core/ui.dart';
import '../../../core/widgets.dart';
import '../../cart/presentation/cart_screen.dart';
import '../../data/store.dart';

class DetailsScreen extends StatefulWidget {
  const DetailsScreen(this.p, {super.key});

  final Product p;

  @override
  State<DetailsScreen> createState() => _DetailsScreenState();
}

class _DetailsScreenState extends State<DetailsScreen> {
  late Product _product;
  late final Future<List<Product>> _relatedProductsFuture;
  bool _descriptionExpanded = false;

  @override
  void initState() {
    super.initState();
    _product = widget.p;
    _relatedProductsFuture = ApiService.products();
  }

  List<Product> _galleryProducts(List<Product> products) {
    final related = products
        .where((item) =>
            item.id != _product.id && item.category == _product.category)
        .toList();
    return <Product>[_product, ...related.take(8)];
  }

  void _selectProduct(Product product) {
    if (product.id == _product.id) return;
    setState(() {
      _product = product;
      _descriptionExpanded = false;
    });
  }

  void _moveGallery(List<Product> items, int direction) {
    if (items.length < 2) return;
    final index = items.indexWhere((item) => item.id == _product.id);
    final current = index < 0 ? 0 : index;
    final next = (current + direction + items.length) % items.length;
    _selectProduct(items[next]);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.light,
      appBar: header(
        context,
        'T-shirt Shop',
        ListenableBuilder(
          listenable: store,
          builder: (context, _) => Badge(
            isLabelVisible: store.cart.isNotEmpty,
            smallSize: 9,
            backgroundColor: Colors.red,
            child: CircleBtn(
              CupertinoIcons.bag,
              onTap: () => open(context, const CartScreen()),
            ),
          ),
        ),
      ),
      body: LayoutBuilder(
        builder: (context, constraints) {
          final width = constraints.maxWidth;
          final desktop = width >= 900;
          final horizontalPadding = width < 360
              ? 14.0
              : width < 600
                  ? 20.0
                  : width < 900
                      ? 28.0
                      : 36.0;

          return Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 1180),
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                padding: EdgeInsets.fromLTRB(
                  horizontalPadding,
                  width < 600 ? 20 : 28,
                  horizontalPadding,
                  28,
                ),
                child: FutureBuilder<List<Product>>(
                  future: _relatedProductsFuture,
                  builder: (context, snapshot) {
                    final items =
                        _galleryProducts(snapshot.data ?? const <Product>[]);
                    if (desktop) {
                      return Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            flex: 11,
                            child: _buildGallery(
                              items,
                              width >= 1200 ? 470 : 390,
                              compact: false,
                            ),
                          ),
                          const SizedBox(width: 42),
                          Expanded(
                            flex: 9,
                            child: Padding(
                              padding: const EdgeInsets.only(top: 12),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.stretch,
                                children: [
                                  _buildHeading(),
                                  const SizedBox(height: 32),
                                  _buildDescription(),
                                ],
                              ),
                            ),
                          ),
                        ],
                      );
                    }

                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        _buildHeading(),
                        const SizedBox(height: 18),
                        _buildGallery(
                          items,
                          width < 380
                              ? 285
                              : width < 600
                                  ? 340
                                  : 410,
                          compact: true,
                        ),
                        const SizedBox(height: 24),
                        _buildDescription(),
                      ],
                    );
                  },
                ),
              ),
            ),
          );
        },
      ),
      bottomNavigationBar: SafeArea(
        top: false,
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 1180),
            child: Padding(
              padding: EdgeInsets.fromLTRB(20, 12, 20, 16.h),
              child: Row(
                children: [
                  ListenableBuilder(
                    listenable: store,
                    builder: (context, _) {
                      final favorite =
                          store.favorites.containsKey(_product.id);
                      return CircleBtn(
                        favorite
                            ? CupertinoIcons.heart_fill
                            : CupertinoIcons.heart,
                        color: const Color(0xFFEFEFF1),
                        iconColor:
                            favorite ? Colors.redAccent : AppColors.dark,
                        onTap: () {
                          store.toggleFavorite(_product);
                          toast(
                            context,
                            favorite
                                ? 'Removed from favorites'
                                : 'Added to favorites',
                          );
                        },
                      );
                    },
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: AppButton(
                      'Add To Cart',
                      icon: const Icon(
                        CupertinoIcons.bag,
                        color: Colors.white,
                      ),
                      onTap: () {
                        store.add(_product);
                        toast(context, 'Added to cart');
                      },
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildHeading() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          _product.title,
          style: raleway(29, w: FontWeight.w700),
        ),
        const SizedBox(height: 10),
        Text(
          _product.category,
          style: raleway(17, c: AppColors.grey),
        ),
        const SizedBox(height: 10),
        Text(
          money(_product.price),
          style: raleway(27, c: AppColors.dark, w: FontWeight.w800),
        ),
      ],
    );
  }

  Widget _buildGallery(
    List<Product> items,
    double imageHeight, {
    required bool compact,
  }) {
    return Column(
      children: [
        SizedBox(
          height: imageHeight,
          width: double.infinity,
          child: Image.network(
            _product.image,
            key: ValueKey(_product.image),
            fit: BoxFit.contain,
            loadingBuilder: (context, child, progress) {
              if (progress == null) return child;
              return const Center(
                child: CircularProgressIndicator(color: AppColors.green),
              );
            },
            errorBuilder: (context, error, stackTrace) => const Center(
              child: Icon(
                Icons.image_not_supported_outlined,
                size: 52,
                color: AppColors.grey,
              ),
            ),
          ),
        ),
        SizedBox(
          height: compact ? 38 : 42,
          width: double.infinity,
          child: Stack(
            alignment: Alignment.center,
            children: [
              Positioned.fill(child: CustomPaint(painter: _GalleryArcPainter())),
              Material(
                color: const Color(0xFF7D858A),
                borderRadius: BorderRadius.circular(22),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    _GalleryArrow(
                      icon: CupertinoIcons.chevron_left,
                      onTap: () => _moveGallery(items, -1),
                    ),
                    _GalleryArrow(
                      icon: CupertinoIcons.chevron_right,
                      onTap: () => _moveGallery(items, 1),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        SizedBox(height: compact ? 18 : 22),
        SizedBox(
          height: compact ? 94 : 104,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: items.length,
            separatorBuilder: (_, __) => const SizedBox(width: 12),
            itemBuilder: (context, index) {
              final item = items[index];
              final selected = item.id == _product.id;
              return InkWell(
                borderRadius: BorderRadius.circular(17),
                onTap: () => _selectProduct(item),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 180),
                  width: compact ? 88 : 100,
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(17),
                    border: Border.all(
                      color: selected
                          ? AppColors.green
                          : const Color(0xFFECECEC),
                      width: selected ? 2 : 1,
                    ),
                  ),
                  child: Image.network(
                    item.image,
                    fit: BoxFit.contain,
                    errorBuilder: (_, __, ___) => const Icon(
                      Icons.image_not_supported_outlined,
                      color: AppColors.grey,
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildDescription() {
    final description = _product.description.trim();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          description.isEmpty
              ? 'No description available for this product.'
              : description,
          maxLines: _descriptionExpanded ? null : 5,
          overflow: _descriptionExpanded
              ? TextOverflow.visible
              : TextOverflow.ellipsis,
          style: poppins(14, c: AppColors.grey),
        ),
        Align(
          alignment: Alignment.centerRight,
          child: TextButton(
            onPressed: () {
              setState(() {
                _descriptionExpanded = !_descriptionExpanded;
              });
            },
            child: Text(
              _descriptionExpanded ? 'Read Less' : 'Read More',
              style: raleway(
                15,
                c: AppColors.green,
                w: FontWeight.w600,
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _GalleryArrow extends StatelessWidget {
  const _GalleryArrow({required this.icon, required this.onTap});

  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(20),
      child: SizedBox(
        width: 36,
        height: 34,
        child: Icon(icon, size: 18, color: Colors.white),
      ),
    );
  }
}

class _GalleryArcPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final path = Path()
      ..moveTo(2, 4)
      ..quadraticBezierTo(
        size.width / 2,
        size.height + 17,
        size.width - 2,
        4,
      );

    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.2
      ..strokeCap = StrokeCap.round
      ..shader = const LinearGradient(
        colors: [Color(0xFFBFC5CE), Color(0xFF4169B1)],
      ).createShader(Offset.zero & size);

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant _GalleryArcPainter oldDelegate) => false;
}
