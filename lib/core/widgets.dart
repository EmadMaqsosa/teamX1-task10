import 'package:flutter/cupertino.dart' show CupertinoIcons;
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'services/api_service.dart';
import '../features/data/store.dart';
import '../features/details/presentation/details_screen.dart';
import 'ui.dart';

String money(double v) => '\$${v.toStringAsFixed(2)}';
void open(BuildContext c, Widget page) => Navigator.push(c, MaterialPageRoute(builder: (_) => page));
BoxDecoration get card => BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16.r));
const grid = SliverGridDelegateWithMaxCrossAxisExtent(maxCrossAxisExtent: 220, childAspectRatio: .7, crossAxisSpacing: 16, mainAxisSpacing: 16);

class CircleBtn extends StatelessWidget {
  const CircleBtn(this.icon, {super.key, this.onTap, this.color = Colors.white, this.iconColor = AppColors.dark});
  final IconData icon;
  final VoidCallback? onTap;
  final Color color, iconColor;
  @override
  Widget build(BuildContext context) => Center(
        widthFactor: 1,
        heightFactor: 1,
        child: Material(
          color: color,
          shape: const CircleBorder(),
          child: InkWell(
            customBorder: const CircleBorder(),
            onTap: onTap,
            child: SizedBox.square(dimension: 40.r, child: Icon(icon, size: 20.r, color: iconColor)),
          ),
        ),
      );
}

class NetImage extends StatelessWidget {
  const NetImage(this.url, {super.key, this.width, this.height});
  final String url;
  final double? width, height;
  @override
  Widget build(BuildContext context) => LayoutBuilder(builder: (_, box) {
        final w = width ?? (box.hasBoundedWidth ? box.maxWidth : 100.0);
        final h = height ?? (box.hasBoundedHeight ? box.maxHeight : w);
        return Image.network(url, width: w, height: h, fit: BoxFit.contain,
            errorBuilder: (_, __, ___) => SizedBox(width: w, height: h, child: const Icon(Icons.broken_image_outlined, color: AppColors.grey)));
      });
}

class AppField extends StatefulWidget {
  const AppField(this.label, {super.key, this.hint, this.controller, this.initial, this.password = false});
  final String label;
  final String? hint, initial;
  final TextEditingController? controller;
  final bool password;
  @override
  State<AppField> createState() => _AppFieldState();
}

class _AppFieldState extends State<AppField> {
  late bool hidden = widget.password;
  @override
  Widget build(BuildContext context) => Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(widget.label, style: raleway(16)),
        SizedBox(height: 12.h),
        TextFormField(
          controller: widget.controller,
          initialValue: widget.initial,
          obscureText: hidden,
          style: poppins(14, c: AppColors.dark),
          decoration: InputDecoration(
            hintText: widget.hint,
            hintStyle: poppins(14),
            filled: true,
            fillColor: AppColors.light,
            border: OutlineInputBorder(borderSide: BorderSide.none, borderRadius: BorderRadius.circular(14.r)),
            suffixIcon: widget.password
                ? IconButton(
                    icon: Icon(hidden ? CupertinoIcons.eye_slash : CupertinoIcons.eye, size: 20.r),
                    onPressed: () => setState(() => hidden = !hidden))
                : null,
          ),
        ),
        SizedBox(height: 20.h),
      ]);
}

void toast(BuildContext c, String m) => ScaffoldMessenger.of(c).showSnackBar(SnackBar(content: Text(m)));

class RecoveryLink extends StatelessWidget {
  const RecoveryLink({super.key});
  @override
  Widget build(BuildContext context) => Align(
      alignment: Alignment.centerRight,
      child: TextButton(onPressed: () => toast(context, 'Not available yet'), child: Text('Recovery Password', style: poppins(12))));
}

class Avatar extends StatelessWidget {
  const Avatar({super.key, this.editable = false});
  final bool editable;
  @override
  Widget build(BuildContext context) => Badge(
      isLabelVisible: editable,
      alignment: const Alignment(.5, .8),
      backgroundColor: AppColors.green,
      padding: const EdgeInsets.all(4),
      label: const Icon(CupertinoIcons.pencil, size: 12, color: Colors.white),
      child: CircleAvatar(radius: 45.r, backgroundColor: AppColors.light, child: Icon(CupertinoIcons.person_fill, size: 45.r, color: AppColors.grey)));
}

PreferredSizeWidget header(BuildContext context, String title, [Widget? action, VoidCallback? onBack, Color background = AppColors.light]) {
  final buttonColor = background == Colors.white ? AppColors.light : Colors.white;
  final bar = AppBar(
    backgroundColor: background,
    surfaceTintColor: Colors.transparent,
    scrolledUnderElevation: 0,
    automaticallyImplyLeading: false,
    centerTitle: true,
    toolbarHeight: 72.r,
    leadingWidth: 64.r,
    title: Text(title, style: raleway(16, w: FontWeight.w600)),
    leading: onBack != null || Navigator.canPop(context)
        ? Padding(padding: EdgeInsets.only(left: 20.r), child: CircleBtn(CupertinoIcons.chevron_back, color: buttonColor, onTap: onBack ?? () => Navigator.pop(context)))
        : null,
    actions: [if (action != null) action, SizedBox(width: 20.r)],
  );
  return PreferredSize(
    preferredSize: Size.fromHeight(72.r),
    child: ColoredBox(color: background, child: bar),
  );
}

class ProductCard extends StatelessWidget {
  const ProductCard(this.p, {super.key, this.dots = false});
  final bool dots;
  final Product p;

  @override
  Widget build(BuildContext context) => GestureDetector(
    onTap: () => open(context, DetailsScreen(p)),
    child: ListenableBuilder(
      listenable: store,
      builder: (_, __) {
        const liked = false;
        return Container(
          decoration: card,
          clipBehavior: Clip.antiAlias,
          child: LayoutBuilder(builder: (context, constraints) {
            final compact = constraints.maxWidth < 170;
            return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
              Expanded(
                flex: 7,
                child: Stack(children: [
                  Positioned.fill(child: Padding(
                    padding: EdgeInsets.all(compact ? 7 : 12),
                    child: NetImage(p.image),
                  )),
                  Positioned(top: 2, right: 2, child: CircleBtn(
                    liked ? CupertinoIcons.heart_fill : CupertinoIcons.heart,
                    iconColor: liked ? Colors.redAccent : AppColors.dark,
                    onTap: null,
                  )),
                ]),
              ),
              Padding(
                padding: EdgeInsets.fromLTRB(compact ? 7 : 10, 3, compact ? 7 : 10, 0),
                child: Text('BEST SELLER', maxLines: 1, overflow: TextOverflow.ellipsis,
                  style: poppins(compact ? 9 : 10, c: AppColors.green)),
              ),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: compact ? 7 : 10),
                child: Text(p.title, maxLines: 2, overflow: TextOverflow.ellipsis,
                  style: raleway(compact ? 11 : 13, c: AppColors.grey)),
              ),
              Padding(
                padding: EdgeInsets.only(left: compact ? 7 : 10, top: 4),
                child: Row(children: [
                  Expanded(child: Text(money(p.price), maxLines: 1, overflow: TextOverflow.ellipsis,
                    style: poppins(compact ? 11 : 13, c: AppColors.dark))),
                  if (dots) ...[
                    for (final color in const [Color(0xFFC91D1D), Color(0xFF0B308E)])
                      Padding(padding: const EdgeInsets.only(right: 6, bottom: 6), child: CircleAvatar(radius: 5, backgroundColor: color)),
                  ] else GestureDetector(
                    onTap: null,
                    child: Container(
                      padding: const EdgeInsets.all(7),
                      decoration: BoxDecoration(color: AppColors.green,
                        borderRadius: BorderRadius.only(topLeft: Radius.circular(14.r))),
                      child: const Icon(CupertinoIcons.plus, color: Colors.white, size: 16),
                    ),
                  ),
                ]),
              ),
            ]);
          }),
        );
      },
    ),
  );
}

void replaceWith(BuildContext c, Widget page) =>
    Navigator.pushAndRemoveUntil(c, MaterialPageRoute(builder: (_) => page), (_) => false);

class AsyncView<T> extends StatelessWidget {
  const AsyncView(this.future, this.builder, {super.key});
  final Future<T> future;
  final Widget Function(T data) builder;
  @override
  Widget build(BuildContext context) => FutureBuilder<T>(
      future: future,
      builder: (_, s) {
        if (s.hasError) return Center(child: Text('${s.error}'));
        if (!s.hasData) return const Center(child: CircularProgressIndicator(color: AppColors.green));
        return builder(s.data as T);
      });
}

class ProductGrid extends StatelessWidget {
  const ProductGrid(this.items, {super.key, this.dots = false, this.padding = const EdgeInsets.all(20)});
  final Iterable<Product> items;
  final bool dots;
  final EdgeInsets padding;
  @override
  Widget build(BuildContext context) =>
      GridView(padding: padding, gridDelegate: grid, children: [for (final p in items) ProductCard(p, dots: dots)]);
}

class SearchField extends StatelessWidget {
  const SearchField(this.hint, {super.key, this.controller, this.onTap, this.onChanged, this.onSubmitted, this.suffix});
  final String hint;
  final TextEditingController? controller;
  final VoidCallback? onTap;
  final ValueChanged<String>? onChanged, onSubmitted;
  final Widget? suffix;
  @override
  Widget build(BuildContext context) => TextField(
        controller: controller,
        readOnly: onTap != null,
        autofocus: onTap == null,
        onTap: onTap,
        onChanged: onChanged,
        onSubmitted: onSubmitted,
        decoration: InputDecoration(
          hintText: hint,
          hintStyle: poppins(12),
          prefixIcon: const Icon(CupertinoIcons.search),
          suffixIcon: suffix,
          filled: true,
          fillColor: Colors.white,
          border: OutlineInputBorder(borderSide: BorderSide.none, borderRadius: BorderRadius.circular(14.r)),
        ),
      );
}

bool isWide(BoxConstraints box) => box.maxWidth >= 800 && box.maxWidth > box.maxHeight;

class FormLayout extends StatelessWidget {
  const FormLayout({super.key, required this.hero, required this.children});
  final Widget hero;
  final List<Widget> children;
  @override
  Widget build(BuildContext context) => SafeArea(
        child: LayoutBuilder(builder: (_, box) {
          final form = Column(mainAxisSize: MainAxisSize.min, children: children);
          return Center(
            child: FittedBox(
              fit: BoxFit.scaleDown,
              child: Container(
                width: box.maxWidth,
                padding: EdgeInsets.symmetric(horizontal: isWide(box) ? box.maxWidth * .06 : 20.w, vertical: 12.h),
                child: isWide(box)
                    ? Row(children: [Expanded(child: hero), SizedBox(width: box.maxWidth * .06), Expanded(child: form)])
                    : Column(mainAxisSize: MainAxisSize.min, children: [hero, SizedBox(height: 24.h), form]),
              ),
            ),
          );
        }),
      );
}
