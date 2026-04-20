import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../theme/app_theme.dart';
import '../../../widgets/custom_image_widget.dart';
import '../../../widgets/status_badge_widget.dart';
import '../../../widgets/empty_state_widget.dart';

class ManagerMenuModuleWidget extends StatefulWidget {
  final VoidCallback onClose;

  const ManagerMenuModuleWidget({super.key, required this.onClose});

  @override
  State<ManagerMenuModuleWidget> createState() =>
      _ManagerMenuModuleWidgetState();
}

class _ManagerMenuModuleWidgetState extends State<ManagerMenuModuleWidget>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _fadeAnim;

  final List<Map<String, dynamic>> _menuMaps = [
    {
      'id': 'm1',
      'name': 'قهوة عربية',
      'price': 8.0,
      'category': 'قهوة',
      'available': true,
      'imageUrl':
          'https://img.rocket.new/generatedImages/rocket_gen_img_14fa78d79-1772889720999.png',
      'semanticLabel':
          'Cup of traditional Arabic coffee in white porcelain cup',
    },
    {
      'id': 'm2',
      'name': 'كابتشينو',
      'price': 15.0,
      'category': 'قهوة',
      'available': true,
      'imageUrl':
          'https://images.unsplash.com/photo-1451647626060-8cc2b22bc4b6',
      'semanticLabel': 'Cappuccino with latte art in a brown ceramic cup',
    },
    {
      'id': 'm3',
      'name': 'لاتيه',
      'price': 16.0,
      'category': 'قهوة',
      'available': true,
      'imageUrl':
          'https://images.unsplash.com/photo-1592036288930-02d0bce6de31',
      'semanticLabel': 'Creamy latte in a tall glass with milk foam',
    },
    {
      'id': 'm4',
      'name': 'تشيز كيك',
      'price': 22.0,
      'category': 'حلويات',
      'available': true,
      'imageUrl':
          'https://images.unsplash.com/photo-1707569859750-b1a954a9de3d',
      'semanticLabel': 'Slice of New York cheesecake with berry topping',
    },
    {
      'id': 'm5',
      'name': 'موهيتو',
      'price': 18.0,
      'category': 'مشروبات باردة',
      'available': false,
      'imageUrl':
          'https://images.unsplash.com/photo-1621621008365-efff1191655b',
      'semanticLabel': 'Mojito mocktail with mint leaves and lime',
    },
    {
      'id': 'm6',
      'name': 'كيك شوكولاتة',
      'price': 25.0,
      'category': 'حلويات',
      'available': true,
      'imageUrl':
          'https://img.rocket.new/generatedImages/rocket_gen_img_115392e35-1772384435704.png',
      'semanticLabel': 'Rich chocolate layer cake with dark ganache frosting',
    },
  ];

  List<Map<String, dynamic>> _items = [];

  @override
  void initState() {
    super.initState();
    _items = List.from(_menuMaps);
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 400),
    );
    _fadeAnim = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOut));
    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _showAddEditDialog({Map<String, dynamic>? existing}) {
    final nameCtrl = TextEditingController(
      text: existing?['name'] as String? ?? '',
    );
    final priceCtrl = TextEditingController(
      text: existing != null ? (existing['price'] as double).toString() : '',
    );
    final categoryCtrl = TextEditingController(
      text: existing?['category'] as String? ?? '',
    );
    bool available = existing?['available'] as bool? ?? true;
    final formKey = GlobalKey<FormState>();

    showDialog(
      context: context,
      builder: (_) => StatefulBuilder(
        builder: (ctx, setDialogState) => Dialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Form(
              key: formKey,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    existing == null ? 'إضافة منتج' : 'تعديل المنتج',
                    style: GoogleFonts.plusJakartaSans(
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 16),
                  TextFormField(
                    controller: nameCtrl,
                    textDirection: TextDirection.rtl,
                    decoration: const InputDecoration(labelText: 'اسم المنتج'),
                    validator: (v) => v == null || v.isEmpty ? 'مطلوب' : null,
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Expanded(
                        child: TextFormField(
                          controller: priceCtrl,
                          keyboardType: TextInputType.number,
                          decoration: const InputDecoration(
                            labelText: 'السعر (ر.س)',
                          ),
                          validator: (v) =>
                              v == null || v.isEmpty ? 'مطلوب' : null,
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: TextFormField(
                          controller: categoryCtrl,
                          textDirection: TextDirection.rtl,
                          decoration: const InputDecoration(labelText: 'الفئة'),
                          validator: (v) =>
                              v == null || v.isEmpty ? 'مطلوب' : null,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Switch(
                        value: available,
                        onChanged: (v) => setDialogState(() => available = v),
                        activeThumbColor: AppTheme.success,
                      ),
                      const SizedBox(width: 8),
                      Text(
                        available ? 'متاح' : 'غير متاح',
                        style: GoogleFonts.plusJakartaSans(
                          fontSize: 13,
                          fontWeight: FontWeight.w500,
                          color: available ? AppTheme.success : AppTheme.error,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton(
                          onPressed: () => Navigator.pop(context),
                          style: OutlinedButton.styleFrom(
                            padding: const EdgeInsets.symmetric(vertical: 12),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          child: Text(
                            'إلغاء',
                            style: GoogleFonts.plusJakartaSans(
                              fontSize: 13,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: FilledButton(
                          onPressed: () {
                            if (formKey.currentState!.validate()) {
                              setState(() {
                                if (existing == null) {
                                  _items.add({
                                    'id':
                                        'new${DateTime.now().millisecondsSinceEpoch}',
                                    'name': nameCtrl.text,
                                    'price':
                                        double.tryParse(priceCtrl.text) ?? 0,
                                    'category': categoryCtrl.text,
                                    'available': available,
                                    'imageUrl': '',
                                    'semanticLabel': 'منتج: ${nameCtrl.text}',
                                  });
                                } else {
                                  final idx = _items.indexWhere(
                                    (e) => e['id'] == existing['id'],
                                  );
                                  if (idx >= 0) {
                                    _items[idx] = {
                                      ..._items[idx],
                                      'name': nameCtrl.text,
                                      'price':
                                          double.tryParse(priceCtrl.text) ?? 0,
                                      'category': categoryCtrl.text,
                                      'available': available,
                                    };
                                  }
                                }
                              });
                              Navigator.pop(context);
                            }
                          },
                          child: Text(
                            'حفظ',
                            style: GoogleFonts.plusJakartaSans(
                              fontSize: 13,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  void _toggleAvailability(int idx) {
    setState(() {
      _items[idx] = {
        ..._items[idx],
        'available': !(_items[idx]['available'] as bool),
      };
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return FadeTransition(
      opacity: _fadeAnim,
      child: Container(
        margin: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: AppTheme.surface,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: AppTheme.outlineVariant),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withAlpha(13),
              blurRadius: 12,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Header
            Container(
              padding: const EdgeInsets.fromLTRB(16, 14, 12, 14),
              decoration: BoxDecoration(
                color: AppTheme.primaryContainer,
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(15),
                  topRight: Radius.circular(15),
                ),
              ),
              child: Row(
                children: [
                  const Icon(
                    Icons.restaurant_menu_rounded,
                    size: 20,
                    color: AppTheme.primary,
                  ),
                  const SizedBox(width: 8),
                  Text(
                    'قائمة المنتجات',
                    style: GoogleFonts.plusJakartaSans(
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                      color: AppTheme.primary,
                    ),
                  ),
                  const Spacer(),
                  TextButton.icon(
                    onPressed: () => _showAddEditDialog(),
                    icon: const Icon(
                      Icons.add_rounded,
                      size: 16,
                      color: AppTheme.primary,
                    ),
                    label: Text(
                      'إضافة',
                      style: GoogleFonts.plusJakartaSans(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: AppTheme.primary,
                      ),
                    ),
                    style: TextButton.styleFrom(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 4,
                      ),
                      minimumSize: Size.zero,
                      tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                    ),
                  ),
                  IconButton(
                    onPressed: widget.onClose,
                    icon: const Icon(
                      Icons.close_rounded,
                      size: 18,
                      color: AppTheme.primary,
                    ),
                    padding: const EdgeInsets.all(4),
                    constraints: const BoxConstraints(),
                  ),
                ],
              ),
            ),
            if (_items.isEmpty)
              EmptyStateWidget(
                icon: Icons.restaurant_menu_outlined,
                title: 'لا توجد منتجات',
                subtitle: 'أضف منتجات لعرضها في نقطة البيع',
                actionLabel: 'إضافة منتج',
                onAction: () => _showAddEditDialog(),
              )
            else
              ListView.separated(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                padding: const EdgeInsets.fromLTRB(12, 12, 12, 16),
                itemCount: _items.length,
                separatorBuilder: (_, __) => const SizedBox(height: 8),
                itemBuilder: (context, i) {
                  final item = _items[i];
                  final available = item['available'] as bool;
                  return Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: AppTheme.background,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: AppTheme.outlineVariant),
                    ),
                    child: Row(
                      children: [
                        // Image
                        ClipRRect(
                          borderRadius: BorderRadius.circular(8),
                          child: (item['imageUrl'] as String).isNotEmpty
                              ? CustomImageWidget(
                                  imageUrl: item['imageUrl'] as String,
                                  width: 48,
                                  height: 48,
                                  fit: BoxFit.cover,
                                  semanticLabel:
                                      item['semanticLabel'] as String,
                                )
                              : Container(
                                  width: 48,
                                  height: 48,
                                  color: AppTheme.surfaceVariant,
                                  child: const Icon(
                                    Icons.fastfood_rounded,
                                    size: 24,
                                    color: AppTheme.outline,
                                  ),
                                ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                item['name'] as String,
                                style: GoogleFonts.plusJakartaSans(
                                  fontSize: 13,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              Row(
                                children: [
                                  Text(
                                    item['category'] as String,
                                    style: GoogleFonts.plusJakartaSans(
                                      fontSize: 11,
                                      color: AppTheme.onSurfaceVariant,
                                    ),
                                  ),
                                  const SizedBox(width: 8),
                                  Text(
                                    '${(item['price'] as double).toStringAsFixed(0)} ر.س',
                                    style: GoogleFonts.plusJakartaSans(
                                      fontSize: 12,
                                      fontWeight: FontWeight.w700,
                                      color: AppTheme.secondary,
                                      fontFeatures: const [
                                        FontFeature.tabularFigures(),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                        StatusBadgeWidget(
                          label: available ? 'متاح' : 'نفد',
                          status: available
                              ? BadgeStatus.success
                              : BadgeStatus.error,
                        ),
                        const SizedBox(width: 8),
                        GestureDetector(
                          onTap: () => _toggleAvailability(i),
                          child: Icon(
                            available
                                ? Icons.toggle_on_rounded
                                : Icons.toggle_off_rounded,
                            size: 28,
                            color: available
                                ? AppTheme.success
                                : AppTheme.outline,
                          ),
                        ),
                        const SizedBox(width: 4),
                        GestureDetector(
                          onTap: () => _showAddEditDialog(existing: item),
                          child: const Icon(
                            Icons.edit_outlined,
                            size: 18,
                            color: AppTheme.outline,
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
          ],
        ),
      ),
    );
  }
}
