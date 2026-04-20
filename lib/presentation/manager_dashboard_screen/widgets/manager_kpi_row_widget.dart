import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../theme/app_theme.dart';

class ManagerKpiRowWidget extends StatelessWidget {
  final double dailyRevenue;
  final int transactionCount;
  final double totalDebt;
  final int lowStockCount;

  const ManagerKpiRowWidget({
    super.key,
    required this.dailyRevenue,
    required this.transactionCount,
    required this.totalDebt,
    required this.lowStockCount,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
      child: GridView.count(
        crossAxisCount: 2,
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        crossAxisSpacing: 10,
        mainAxisSpacing: 10,
        childAspectRatio: 1.7,
        children: [
          _KpiCard(
            label: 'إيرادات اليوم',
            value: '${dailyRevenue.toStringAsFixed(1)} ر.س',
            icon: Icons.trending_up_rounded,
            iconColor: AppTheme.success,
            bgColor: AppTheme.successContainer,
            trend: '+12.4%',
            trendPositive: true,
          ),
          _KpiCard(
            label: 'عدد الطلبات',
            value: '$transactionCount طلب',
            icon: Icons.receipt_long_rounded,
            iconColor: AppTheme.info,
            bgColor: AppTheme.infoContainer,
            trend: '+3 عن أمس',
            trendPositive: true,
          ),
          _KpiCard(
            label: 'إجمالي الديون',
            value: '${totalDebt.toStringAsFixed(0)} ر.س',
            icon: Icons.account_balance_wallet_rounded,
            iconColor: AppTheme.warning,
            bgColor: AppTheme.warningContainer,
            trend: '5 عملاء',
            trendPositive: false,
          ),
          _KpiCard(
            label: 'تنبيه المخزون',
            value: '$lowStockCount أصناف',
            icon: Icons.warning_amber_rounded,
            iconColor: AppTheme.error,
            bgColor: AppTheme.errorContainer,
            trend: 'نفدت قريباً',
            trendPositive: false,
            isAlert: true,
          ),
        ],
      ),
    );
  }
}

class _KpiCard extends StatelessWidget {
  final String label;
  final String value;
  final IconData icon;
  final Color iconColor;
  final Color bgColor;
  final String trend;
  final bool trendPositive;
  final bool isAlert;

  const _KpiCard({
    required this.label,
    required this.value,
    required this.icon,
    required this.iconColor,
    required this.bgColor,
    required this.trend,
    required this.trendPositive,
    this.isAlert = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppTheme.surface,
        borderRadius: BorderRadius.circular(14),
        border: isAlert
            ? Border.all(color: AppTheme.error.withAlpha(77), width: 1.5)
            : Border.all(color: AppTheme.outlineVariant),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withAlpha(10),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                padding: const EdgeInsets.all(6),
                decoration: BoxDecoration(
                  color: bgColor,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(icon, size: 16, color: iconColor),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                decoration: BoxDecoration(
                  color: trendPositive
                      ? AppTheme.successContainer
                      : AppTheme.warningContainer,
                  borderRadius: BorderRadius.circular(100),
                ),
                child: Text(
                  trend,
                  style: GoogleFonts.plusJakartaSans(
                    fontSize: 9,
                    fontWeight: FontWeight.w600,
                    color: trendPositive ? AppTheme.success : AppTheme.warning,
                  ),
                ),
              ),
            ],
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                value,
                style: GoogleFonts.plusJakartaSans(
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                  color: AppTheme.onSurface,
                  fontFeatures: const [FontFeature.tabularFigures()],
                ),
              ),
              Text(
                label,
                style: GoogleFonts.plusJakartaSans(
                  fontSize: 11,
                  color: AppTheme.onSurfaceVariant,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
