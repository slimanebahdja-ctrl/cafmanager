import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../theme/app_theme.dart';
import '../../../widgets/status_badge_widget.dart';
import '../../../widgets/empty_state_widget.dart';

class ManagerDebtsModuleWidget extends StatefulWidget {
  final VoidCallback onClose;

  const ManagerDebtsModuleWidget({super.key, required this.onClose});

  @override
  State<ManagerDebtsModuleWidget> createState() =>
      _ManagerDebtsModuleWidgetState();
}

class _ManagerDebtsModuleWidgetState extends State<ManagerDebtsModuleWidget>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _fadeAnim;

  final List<Map<String, dynamic>> _debtMaps = [
    {
      'id': 'd1',
      'customerName': 'محمد العنزي',
      'amount': 87.50,
      'paidAmount': 0.0,
      'date': '2026-04-19',
      'items': 'كابتشينو × 3، تشيز كيك × 2',
      'status': 'pending',
      'worker': 'فيصل العتيبي',
    },
    {
      'id': 'd2',
      'customerName': 'سارة الدوسري',
      'amount': 45.00,
      'paidAmount': 20.0,
      'date': '2026-04-19',
      'items': 'لاتيه × 2، كرواسان × 1',
      'status': 'partial',
      'worker': 'منى الشهري',
    },
    {
      'id': 'd3',
      'customerName': 'عبدالله القحطاني',
      'amount': 62.00,
      'paidAmount': 0.0,
      'date': '2026-04-18',
      'items': 'أمريكانو × 4، كيك شوكولاتة × 1',
      'status': 'pending',
      'worker': 'فيصل العتيبي',
    },
    {
      'id': 'd4',
      'customerName': 'نورة الشمري',
      'amount': 33.00,
      'paidAmount': 33.0,
      'date': '2026-04-17',
      'items': 'قهوة عربية × 3، شاي أخضر × 1',
      'status': 'settled',
      'worker': 'منى الشهري',
    },
    {
      'id': 'd5',
      'customerName': 'خالد المطيري',
      'amount': 114.50,
      'paidAmount': 50.0,
      'date': '2026-04-17',
      'items': 'كابتشينو × 5، كيك شوكولاتة × 2، تشيز كيك × 1',
      'status': 'partial',
      'worker': 'فيصل العتيبي',
    },
  ];

  List<Map<String, dynamic>> _debts = [];

  @override
  void initState() {
    super.initState();
    _debts = List.from(_debtMaps);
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

  double get _totalDebt => _debts
      .where((d) => d['status'] != 'settled')
      .fold(
        0.0,
        (sum, d) =>
            sum + ((d['amount'] as double) - (d['paidAmount'] as double)),
      );

  void _markPayment(Map<String, dynamic> debt) {
    final remaining =
        (debt['amount'] as double) - (debt['paidAmount'] as double);
    final amtCtrl = TextEditingController(text: remaining.toStringAsFixed(2));
    showDialog(
      context: context,
      builder: (_) => Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                'تسجيل دفعة',
                style: GoogleFonts.plusJakartaSans(
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'العميل: ${debt['customerName']}',
                style: GoogleFonts.plusJakartaSans(
                  fontSize: 13,
                  color: AppTheme.onSurfaceVariant,
                ),
              ),
              Text(
                'المبلغ المتبقي: ${remaining.toStringAsFixed(2)} ر.س',
                style: GoogleFonts.plusJakartaSans(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: AppTheme.warning,
                ),
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: amtCtrl,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(labelText: 'المبلغ المدفوع'),
              ),
              const SizedBox(height: 20),
              FilledButton(
                onPressed: () {
                  final paid = double.tryParse(amtCtrl.text) ?? 0;
                  setState(() {
                    final idx = _debts.indexWhere((d) => d['id'] == debt['id']);
                    if (idx >= 0) {
                      final newPaid = (debt['paidAmount'] as double) + paid;
                      final total = debt['amount'] as double;
                      _debts[idx] = {
                        ..._debts[idx],
                        'paidAmount': newPaid.clamp(0, total),
                        'status': newPaid >= total ? 'settled' : 'partial',
                      };
                    }
                  });
                  Navigator.pop(context);
                },
                child: Text(
                  'تأكيد الدفع',
                  style: GoogleFonts.plusJakartaSans(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  BadgeStatus _badgeStatus(String status) {
    switch (status) {
      case 'settled':
        return BadgeStatus.success;
      case 'partial':
        return BadgeStatus.warning;
      default:
        return BadgeStatus.error;
    }
  }

  String _statusLabel(String status) {
    switch (status) {
      case 'settled':
        return 'مسدد';
      case 'partial':
        return 'جزئي';
      default:
        return 'معلق';
    }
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
              decoration: const BoxDecoration(
                color: Color(0xFFFEF3C7),
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(15),
                  topRight: Radius.circular(15),
                ),
              ),
              child: Row(
                children: [
                  const Icon(
                    Icons.account_balance_wallet_rounded,
                    size: 20,
                    color: AppTheme.warning,
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'الديون',
                          style: GoogleFonts.plusJakartaSans(
                            fontSize: 15,
                            fontWeight: FontWeight.w700,
                            color: AppTheme.warning,
                          ),
                        ),
                        Text(
                          'إجمالي غير المسدد: ${_totalDebt.toStringAsFixed(2)} ر.س',
                          style: GoogleFonts.plusJakartaSans(
                            fontSize: 11,
                            color: AppTheme.warning,
                            fontFeatures: const [FontFeature.tabularFigures()],
                          ),
                        ),
                      ],
                    ),
                  ),
                  IconButton(
                    onPressed: widget.onClose,
                    icon: const Icon(
                      Icons.close_rounded,
                      size: 18,
                      color: AppTheme.warning,
                    ),
                    padding: const EdgeInsets.all(4),
                    constraints: const BoxConstraints(),
                  ),
                ],
              ),
            ),
            // Debt list
            if (_debts.isEmpty)
              EmptyStateWidget(
                icon: Icons.account_balance_wallet_outlined,
                title: 'لا توجد ديون مسجلة',
                subtitle: 'ستظهر هنا الديون عند تسجيلها من نقطة البيع',
              )
            else
              ListView.separated(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                padding: const EdgeInsets.fromLTRB(12, 12, 12, 16),
                itemCount: _debts.length,
                separatorBuilder: (_, __) => const SizedBox(height: 8),
                itemBuilder: (context, i) {
                  final debt = _debts[i];
                  final total = debt['amount'] as double;
                  final paid = debt['paidAmount'] as double;
                  final remaining = total - paid;
                  final isSettled = debt['status'] == 'settled';

                  return Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: isSettled
                          ? AppTheme.successContainer.withAlpha(77)
                          : AppTheme.background,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: isSettled
                            ? AppTheme.success.withAlpha(51)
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
                                debt['customerName'] as String,
                                style: GoogleFonts.plusJakartaSans(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                            StatusBadgeWidget(
                              label: _statusLabel(debt['status'] as String),
                              status: _badgeStatus(debt['status'] as String),
                            ),
                          ],
                        ),
                        const SizedBox(height: 4),
                        Text(
                          debt['items'] as String,
                          style: GoogleFonts.plusJakartaSans(
                            fontSize: 11,
                            color: AppTheme.onSurfaceVariant,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        const SizedBox(height: 4),
                        Row(
                          children: [
                            Text(
                              'المبلغ: ${total.toStringAsFixed(2)} ر.س',
                              style: GoogleFonts.plusJakartaSans(
                                fontSize: 12,
                                fontWeight: FontWeight.w500,
                                fontFeatures: const [
                                  FontFeature.tabularFigures(),
                                ],
                              ),
                            ),
                            if (paid > 0) ...[
                              Text(
                                ' | مدفوع: ${paid.toStringAsFixed(2)} ر.س',
                                style: GoogleFonts.plusJakartaSans(
                                  fontSize: 12,
                                  color: AppTheme.success,
                                  fontFeatures: const [
                                    FontFeature.tabularFigures(),
                                  ],
                                ),
                              ),
                            ],
                          ],
                        ),
                        const SizedBox(height: 6),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Row(
                              children: [
                                const Icon(
                                  Icons.person_outline_rounded,
                                  size: 12,
                                  color: AppTheme.outline,
                                ),
                                const SizedBox(width: 4),
                                Text(
                                  debt['worker'] as String,
                                  style: GoogleFonts.plusJakartaSans(
                                    fontSize: 10,
                                    color: AppTheme.outline,
                                  ),
                                ),
                                const SizedBox(width: 8),
                                const Icon(
                                  Icons.calendar_today_outlined,
                                  size: 12,
                                  color: AppTheme.outline,
                                ),
                                const SizedBox(width: 4),
                                Text(
                                  debt['date'] as String,
                                  style: GoogleFonts.plusJakartaSans(
                                    fontSize: 10,
                                    color: AppTheme.outline,
                                  ),
                                ),
                              ],
                            ),
                            if (!isSettled)
                              GestureDetector(
                                onTap: () => _markPayment(debt),
                                child: Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 10,
                                    vertical: 4,
                                  ),
                                  decoration: BoxDecoration(
                                    color: AppTheme.primaryContainer,
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  child: Text(
                                    'تسجيل دفعة',
                                    style: GoogleFonts.plusJakartaSans(
                                      fontSize: 11,
                                      fontWeight: FontWeight.w600,
                                      color: AppTheme.primary,
                                    ),
                                  ),
                                ),
                              ),
                          ],
                        ),
                        if (!isSettled) ...[
                          const SizedBox(height: 6),
                          ClipRRect(
                            borderRadius: BorderRadius.circular(4),
                            child: LinearProgressIndicator(
                              value: total > 0 ? paid / total : 0,
                              backgroundColor: AppTheme.outlineVariant,
                              valueColor: const AlwaysStoppedAnimation<Color>(
                                AppTheme.success,
                              ),
                              minHeight: 4,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            'المتبقي: ${remaining.toStringAsFixed(2)} ر.س',
                            style: GoogleFonts.plusJakartaSans(
                              fontSize: 10,
                              color: AppTheme.warning,
                              fontWeight: FontWeight.w600,
                              fontFeatures: const [
                                FontFeature.tabularFigures(),
                              ],
                            ),
                          ),
                        ],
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
