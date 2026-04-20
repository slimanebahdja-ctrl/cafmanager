import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../theme/app_theme.dart';
import '../../../widgets/custom_image_widget.dart';

class PosMenuGridWidget extends StatefulWidget {
  final List<Map<String, dynamic>> items;
  final List<Map<String, dynamic>> cartItems;
  final ValueChanged<Map<String, dynamic>> onAddToCart;
  final int crossAxisCount;

  const PosMenuGridWidget({
    super.key,
    required this.items,
    required this.cartItems,
    required this.onAddToCart,
    this.crossAxisCount = 2,
  });

  @override
  State<PosMenuGridWidget> createState() => _PosMenuGridWidgetState();
}

class _PosMenuGridWidgetState extends State<PosMenuGridWidget>
    with SingleTickerProviderStateMixin {
  late AnimationController _entranceController;
  final List<Animation<double>> _itemAnimations = [];

  @override
  void initState() {
    super.initState();
    _entranceController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    );
    _rebuildAnimations();
    _entranceController.forward();
  }

  void _rebuildAnimations() {
    _itemAnimations.clear();
    for (int i = 0; i < widget.items.length; i++) {
      final start = (i * 50).clamp(0, 400) / 1000.0;
      final end = (start + 0.4).clamp(0.0, 1.0);
      _itemAnimations.add(
        Tween<double>(begin: 0.0, end: 1.0).animate(
          CurvedAnimation(
            parent: _entranceController,
            curve: Interval(start, end, curve: Curves.easeOutCubic),
          ),
        ),
      );
    }
  }

  @override
  void didUpdateWidget(covariant PosMenuGridWidget oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.items.length != widget.items.length) {
      _rebuildAnimations();
      _entranceController.forward(from: 0.0);
    }
  }

  @override
  void dispose() {
    _entranceController.dispose();
    super.dispose();
  }

  int _cartQty(String id) {
    final idx = widget.cartItems.indexWhere((c) => c['id'] == id);
    if (idx >= 0) return widget.cartItems[idx]['qty'] as int;
    return 0;
  }

  @override
  Widget build(BuildContext context) {
    if (widget.items.isEmpty) {
      return const Center(child: Text('لا توجد عناصر في هذه الفئة'));
    }
    return GridView.builder(
      padding: const EdgeInsets.all(12),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: widget.crossAxisCount,
        crossAxisSpacing: 10,
        mainAxisSpacing: 10,
        childAspectRatio: 0.85,
      ),
      itemCount: widget.items.length,
      itemBuilder: (context, i) {
        final anim = i < _itemAnimations.length
            ? _itemAnimations[i]
            : const AlwaysStoppedAnimation(1.0);
        return FadeTransition(
          opacity: anim,
          child: SlideTransition(
            position: Tween<Offset>(
              begin: const Offset(0, 0.15),
              end: Offset.zero,
            ).animate(anim),
            child: _MenuItemCard(
              item: widget.items[i],
              cartQty: _cartQty(widget.items[i]['id'] as String),
              onTap: () {
                HapticFeedback.lightImpact();
                widget.onAddToCart(widget.items[i]);
              },
            ),
          ),
        );
      },
    );
  }
}

class _MenuItemCard extends StatefulWidget {
  final Map<String, dynamic> item;
  final int cartQty;
  final VoidCallback onTap;

  const _MenuItemCard({
    required this.item,
    required this.cartQty,
    required this.onTap,
  });

  @override
  State<_MenuItemCard> createState() => _MenuItemCardState();
}

class _MenuItemCardState extends State<_MenuItemCard>
    with SingleTickerProviderStateMixin {
  late AnimationController _pressController;
  late Animation<double> _scaleAnim;

  @override
  void initState() {
    super.initState();
    _pressController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 120),
    );
    _scaleAnim = Tween<double>(begin: 1.0, end: 0.95).animate(
      CurvedAnimation(parent: _pressController, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _pressController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final available = widget.item['available'] as bool;
    final price = widget.item['price'] as double;
    final qty = widget.cartQty;

    return ScaleTransition(
      scale: _scaleAnim,
      child: GestureDetector(
        onTapDown: (_) => available ? _pressController.forward() : null,
        onTapUp: (_) {
          _pressController.reverse();
          widget.onTap();
        },
        onTapCancel: () => _pressController.reverse(),
        child: Container(
          decoration: BoxDecoration(
            color: available ? AppTheme.surface : AppTheme.surfaceVariant,
            borderRadius: BorderRadius.circular(14),
            border: qty > 0
                ? Border.all(color: AppTheme.primary, width: 2)
                : Border.all(color: AppTheme.outlineVariant, width: 1),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withAlpha(13),
                blurRadius: 8,
                offset: const Offset(0, 3),
              ),
            ],
          ),
          child: Stack(
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // Image
                  Expanded(
                    flex: 5,
                    child: ClipRRect(
                      borderRadius: const BorderRadius.only(
                        topLeft: Radius.circular(13),
                        topRight: Radius.circular(13),
                      ),
                      child: ColorFiltered(
                        colorFilter: available
                            ? const ColorFilter.mode(
                                Colors.transparent,
                                BlendMode.saturation,
                              )
                            : const ColorFilter.matrix([
                                0.2126,
                                0.7152,
                                0.0722,
                                0,
                                0,
                                0.2126,
                                0.7152,
                                0.0722,
                                0,
                                0,
                                0.2126,
                                0.7152,
                                0.0722,
                                0,
                                0,
                                0,
                                0,
                                0,
                                1,
                                0,
                              ]),
                        child: CustomImageWidget(
                          imageUrl: widget.item['imageUrl'] as String,
                          width: double.infinity,
                          height: double.infinity,
                          fit: BoxFit.cover,
                          semanticLabel: widget.item['semanticLabel'] as String,
                        ),
                      ),
                    ),
                  ),
                  // Info
                  Expanded(
                    flex: 4,
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(8, 6, 8, 8),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            widget.item['name'] as String,
                            style: GoogleFonts.plusJakartaSans(
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                              color: available
                                  ? AppTheme.onSurface
                                  : AppTheme.outline,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                '${price.toStringAsFixed(0)} ر.س',
                                style: GoogleFonts.plusJakartaSans(
                                  fontSize: 13,
                                  fontWeight: FontWeight.w700,
                                  color: AppTheme.secondary,
                                  fontFeatures: const [
                                    FontFeature.tabularFigures(),
                                  ],
                                ),
                              ),
                              if (!available)
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 6,
                                    vertical: 2,
                                  ),
                                  decoration: BoxDecoration(
                                    color: AppTheme.errorContainer,
                                    borderRadius: BorderRadius.circular(6),
                                  ),
                                  child: Text(
                                    'نفد',
                                    style: GoogleFonts.plusJakartaSans(
                                      fontSize: 9,
                                      fontWeight: FontWeight.w600,
                                      color: AppTheme.error,
                                    ),
                                  ),
                                ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
              // Cart qty badge
              if (qty > 0)
                Positioned(
                  top: 6,
                  right: 6,
                  child: Container(
                    width: 22,
                    height: 22,
                    decoration: const BoxDecoration(
                      color: AppTheme.primary,
                      shape: BoxShape.circle,
                    ),
                    child: Center(
                      child: Text(
                        '$qty',
                        style: GoogleFonts.plusJakartaSans(
                          fontSize: 11,
                          fontWeight: FontWeight.w700,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
