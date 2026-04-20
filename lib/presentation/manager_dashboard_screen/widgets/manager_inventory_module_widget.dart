import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../theme/app_theme.dart';
import '../../../widgets/status_badge_widget.dart';
import '../../../widgets/empty_state_widget.dart';

class ManagerInventoryModuleWidget extends StatefulWidget {
  final VoidCallback onClose;

  const ManagerInventoryModuleWidget({super.key, required this.onClose});

  @override
  State<ManagerInventoryModuleWidget> createState() =>
      _ManagerInventoryModuleWidgetState();
}

class _ManagerInventoryModuleWidgetState
    extends State<ManagerInventoryModuleWidget>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _fadeAnim;

  final List<Map<String, dynamic>> _inventoryMaps = [
    {
      'id': 'inv1',
      'name': 'حبوب القهوة',
      'unit': 'كيلو',
      'quantity': 2.5,
      'minStock': 5.0,
      'category': 'مواد خام',
      'status': 'low',
    },
    {
      'id': 'inv2',
      'name': 'حليب كامل الدسم',
      'unit': 'لتر',
      'quantity': 3.0,
      'minStock': 10.0,
      'category': 'مواد خام',
      'status': 'low',
    },
    {
      'id': 'inv3',
      'name': 'سكر',
      'unit': 'كيلو',
      'quantity': 8.0,
      'minStock': 5.0,
      'category': 'مواد خام',
      'status': 'ok',
    },
    {
      'id': 'inv4',
      'name': 'أكواب ورقية',
      'unit': 'قطعة',
      'quantity': 45.0,
      'minStock': 100.0,
      'category': 'تغليف',
      'status': 'low',
    },
    {
      'id': 'inv5',
      'name': 'شراب الفانيلا',
      'unit': 'مل',
      'quantity': 800.0,
      'minStock': 500.0,
      'category': 'نكهات',
      'status': 'ok',
    },
    {
      'id': 'inv6',
      'name': 'كريمة مخفوقة',
      'unit': 'علبة',
      'quantity': 6.0,
      'minStock': 4.0,
      'category': 'مواد خام',
      'status': 'ok',
    },
    {
      'id': 'inv7',
      'name': 'شاي أخضر',
      'unit': 'جرام',
      'quantity': 250.0,
      'minStock': 200.0,
      'category': 'شاي',
      'status': 'ok',
    },
  ];

  List<Map<String, dynamic>> _items = [];

  @override
  void initState() {
    super.initState();
    _items = List.from(_inventoryMaps);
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
    final qtyCtrl = TextEditingController(
      text: existing != null ? (existing['quantity'] as double).toString() : '',
    );
    final unitCtrl = TextEditingController(
      text: existing?['unit'] as String? ?? '',
    );
    final minCtrl = TextEditingController(
      text: existing != null ? (existing['minStock'] as double).toString() : '',
    );
    final formKey = GlobalKey<FormState>();

    showDialog(
      context: context,
      builder: (_) => Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Form(
            key: formKey,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  existing == null ? 'إضافة صنف للمخزون' : 'تعديل الصنف',
                  style: GoogleFonts.plusJakartaSans(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 16),
                TextFormField(
                  controller: nameCtrl,
                  textDirection: TextDirection.rtl,
                  decoration: const InputDecoration(labelText: 'اسم الصنف'),
                  validator: (v) => v == null || v.isEmpty ? 'مطلوب' : null,
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: TextFormField(
                        controller: qtyCtrl,
                        keyboardType: TextInputType.number,
                        decoration: const InputDecoration(labelText: 'الكمية'),
                        validator: (v) =>
                            v == null || v.isEmpty ? 'مطلوب' : null,
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: TextFormField(
                        controller: unitCtrl,
                        textDirection: TextDirection.rtl,
                        decoration: const InputDecoration(labelText: 'الوحدة'),
                        validator: (v) =>
                            v == null || v.isEmpty ? 'مطلوب' : null,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                TextFormField(
                  controller: minCtrl,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(
                    labelText: 'الحد الأدنى للتنبيه',
                  ),
                  validator: (v) => v == null || v.isEmpty ? 'مطلوب' : null,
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
                            final qty = double.tryParse(qtyCtrl.text) ?? 0;
                            final min = double.tryParse(minCtrl.text) ?? 0;
                            setState(() {
                              if (existing == null) {
                                _items.add({
                                  'id':
                                      'inv${DateTime.now().millisecondsSinceEpoch}',
                                  'name': nameCtrl.text,
                                  'unit': unitCtrl.text,
                                  'quantity': qty,
                                  'minStock': min,
                                  'category': 'مواد خام',
                                  'status': qty < min ? 'low' : 'ok',
                                });
                              } else {
                                final idx = _items.indexWhere(
                                  (e) => e['id'] == existing['id'],
                                );
                                if (idx >= 0) {
                                  _items[idx] = {
                                    ..._items[idx],
                                    'name': nameCtrl.text,
                                    'unit': unitCtrl.text,
                                    'quantity': qty,
                                    'minStock': min,
                                    'status': qty < min ? 'low' : 'ok',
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
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final lowItems = _items.where((e) => e['status'] == 'low').toList();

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
              decoration: const BoxDecoration(
                color: Color(0xFFDCF5E8),
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(15),
                  topRight: Radius.circular(15),
                ),
              ),
              child: Row(
                children: [
                  const Icon(
                    Icons.inventory_2_rounded,
                    size: 20,
                    color: AppTheme.success,
                  ),
                  const SizedBox(width: 8),
                  Text(
                    'المخزون',
                    style: GoogleFonts.plusJakartaSans(
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                      color: AppTheme.success,
                    ),
                  ),
                  const Spacer(),
                  TextButton.icon(
                    onPressed: () => _showAddEditDialog(),
                    icon: const Icon(
                      Icons.add_rounded,
                      size: 16,
                      color: AppTheme.success,
                    ),
                    label: Text(
                      'إضافة',
                      style: GoogleFonts.plusJakartaSans(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: AppTheme.success,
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
                      color: AppTheme.success,
                    ),
                    padding: const EdgeInsets.all(4),
                    constraints: const BoxConstraints(),
                  ),
                ],
              ),
            ),
            // Low stock alert
            if (lowItems.isNotEmpty)
              Container(
                margin: const EdgeInsets.all(12),
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: AppTheme.errorContainer,
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: AppTheme.error.withAlpha(77)),
                ),
                child: Row(
                  children: [
                    const Icon(
                      Icons.warning_amber_rounded,
                      size: 16,
                      color: AppTheme.error,
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        '${lowItems.length} أصناف على وشك النفاد: ${lowItems.map((e) => e['name']).join('، ')}',
                        style: GoogleFonts.plusJakartaSans(
                          fontSize: 11,
                          fontWeight: FontWeight.w500,
                          color: AppTheme.error,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            // Inventory list
            if (_items.isEmpty)
              EmptyStateWidget(
                icon: Icons.inventory_2_outlined,
                title: 'لا توجد أصناف في المخزون',
                subtitle: 'أضف الأصناف لتتبع المخزون',
                actionLabel: 'إضافة صنف',
                onAction: () => _showAddEditDialog(),
              )
            else
              ListView.separated(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                padding: const EdgeInsets.fromLTRB(12, 4, 12, 16),
                itemCount: _items.length,
                separatorBuilder: (_, __) => const SizedBox(height: 8),
                itemBuilder: (context, i) {
                  final item = _items[i];
                  final isLow = item['status'] == 'low';
                  final qty = item['quantity'] as double;
                  final min = item['minStock'] as double;
                  final progress = (qty / (min * 2)).clamp(0.0, 1.0);

                  return Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: isLow
                          ? AppTheme.errorContainer.withAlpha(102)
                          : AppTheme.background,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: isLow
                            ? AppTheme.error.withAlpha(51)
                            : AppTheme.outlineVariant,
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Expanded(
                              child: Text(
                                item['name'] as String,
                                style: GoogleFonts.plusJakartaSans(
                                  fontSize: 13,
                                  fontWeight: FontWeight.w600,
                                  color: AppTheme.onSurface,
                                ),
                              ),
                            ),
                            StatusBadgeWidget(
                              label: isLow ? 'مخزون منخفض' : 'متوفر',
                              status: isLow
                                  ? BadgeStatus.error
                                  : BadgeStatus.success,
                            ),
                            const SizedBox(width: 8),
                            GestureDetector(
                              onTap: () => _showAddEditDialog(existing: item),
                              child: const Icon(
                                Icons.edit_outlined,
                                size: 16,
                                color: AppTheme.outline,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 6),
                        Row(
                          children: [
                            Text(
                              '${qty.toStringAsFixed(1)} ${item['unit']}',
                              style: GoogleFonts.plusJakartaSans(
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                                color: isLow
                                    ? AppTheme.error
                                    : AppTheme.success,
                                fontFeatures: const [
                                  FontFeature.tabularFigures(),
                                ],
                              ),
                            ),
                            Text(
                              ' / الحد الأدنى: ${min.toStringAsFixed(0)} ${item['unit']}',
                              style: GoogleFonts.plusJakartaSans(
                                fontSize: 11,
                                color: AppTheme.outline,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 6),
                        ClipRRect(
                          borderRadius: BorderRadius.circular(4),
                          child: LinearProgressIndicator(
                            value: progress,
                            backgroundColor: AppTheme.outlineVariant,
                            valueColor: AlwaysStoppedAnimation<Color>(
                              isLow ? AppTheme.error : AppTheme.success,
                            ),
                            minHeight: 4,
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
