import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:fl_chart/fl_chart.dart';
import '../../../theme/app_theme.dart';
import '../../../widgets/status_badge_widget.dart';

class ManagerSalesModuleWidget extends StatefulWidget {
  final VoidCallback onClose;

  const ManagerSalesModuleWidget({super.key, required this.onClose});

  @override
  State<ManagerSalesModuleWidget> createState() =>
      _ManagerSalesModuleWidgetState();
}

class _ManagerSalesModuleWidgetState extends State<ManagerSalesModuleWidget>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _fadeAnim;

  // Mock hourly sales data
  final List<Map<String, dynamic>> _hourlySalesMaps = [
    {'hour': 8, 'amount': 120.0},
    {'hour': 9, 'amount': 245.0},
    {'hour': 10, 'amount': 310.0},
    {'hour': 11, 'amount': 280.0},
    {'hour': 12, 'amount': 420.0},
    {'hour': 13, 'amount': 390.0},
    {'hour': 14, 'amount': 215.0},
    {'hour': 15, 'amount': 180.0},
    {'hour': 16, 'amount': 290.0},
    {'hour': 17, 'amount': 340.0},
    {'hour': 18, 'amount': 410.0},
    {'hour': 19, 'amount': 285.0},
  ];

  final List<Map<String, dynamic>> _transactionMaps = [
    {
      'id': 'T-0089',
      'items': 'كابتشينو × 2، كرواسان × 1',
      'amount': 42.0,
      'time': '23:41',
      'worker': 'فيصل العتيبي',
      'type': 'sale',
    },
    {
      'id': 'T-0088',
      'items': 'قهوة عربية × 3',
      'amount': 24.0,
      'time': '23:28',
      'worker': 'فيصل العتيبي',
      'type': 'sale',
    },
    {
      'id': 'T-0087',
      'items': 'لاتيه × 1، تشيز كيك × 1',
      'amount': 38.0,
      'time': '23:15',
      'worker': 'منى الشهري',
      'type': 'sale',
    },
    {
      'id': 'T-0086',
      'items': 'أمريكانو × 2، شاي بالحليب × 1',
      'amount': 35.0,
      'time': '22:59',
      'worker': 'منى الشهري',
      'type': 'debt',
    },
    {
      'id': 'T-0085',
      'items': 'كيك شوكولاتة × 2',
      'amount': 50.0,
      'time': '22:44',
      'worker': 'فيصل العتيبي',
      'type': 'sale',
    },
  ];

  @override
  void initState() {
    super.initState();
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

  List<FlSpot> get _spots => _hourlySalesMaps
      .asMap()
      .entries
      .map((e) => FlSpot(e.key.toDouble(), e.value['amount'] as double))
      .toList();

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
            _buildModuleHeader(theme),
            // Chart
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'المبيعات بالساعة (ر.س)',
                    style: theme.textTheme.labelMedium?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                  ),
                  const SizedBox(height: 8),
                  SizedBox(
                    height: 160,
                    child: LineChart(
                      LineChartData(
                        gridData: FlGridData(
                          drawVerticalLine: false,
                          horizontalInterval: 100,
                          getDrawingHorizontalLine: (_) => FlLine(
                            color: AppTheme.outlineVariant,
                            strokeWidth: 1,
                            dashArray: [4, 4],
                          ),
                        ),
                        titlesData: FlTitlesData(
                          leftTitles: AxisTitles(
                            sideTitles: SideTitles(
                              showTitles: true,
                              interval: 200,
                              reservedSize: 36,
                              getTitlesWidget: (v, _) => Text(
                                v.toInt().toString(),
                                style: GoogleFonts.plusJakartaSans(
                                  fontSize: 9,
                                  color: AppTheme.onSurfaceVariant,
                                ),
                              ),
                            ),
                          ),
                          bottomTitles: AxisTitles(
                            sideTitles: SideTitles(
                              showTitles: true,
                              interval: 2,
                              getTitlesWidget: (v, _) {
                                final idx = v.toInt();
                                if (idx < _hourlySalesMaps.length) {
                                  return Text(
                                    '${_hourlySalesMaps[idx]['hour']}',
                                    style: GoogleFonts.plusJakartaSans(
                                      fontSize: 9,
                                      color: AppTheme.onSurfaceVariant,
                                    ),
                                  );
                                }
                                return const SizedBox.shrink();
                              },
                            ),
                          ),
                          rightTitles: const AxisTitles(
                            sideTitles: SideTitles(showTitles: false),
                          ),
                          topTitles: const AxisTitles(
                            sideTitles: SideTitles(showTitles: false),
                          ),
                        ),
                        borderData: FlBorderData(show: false),
                        lineBarsData: [
                          LineChartBarData(
                            spots: _spots,
                            isCurved: true,
                            curveSmoothness: 0.3,
                            color: AppTheme.primary,
                            barWidth: 2.5,
                            dotData: const FlDotData(show: false),
                            belowBarData: BarAreaData(
                              show: true,
                              gradient: LinearGradient(
                                colors: [
                                  AppTheme.primary.withAlpha(51),
                                  AppTheme.primary.withAlpha(0),
                                ],
                                begin: Alignment.topCenter,
                                end: Alignment.bottomCenter,
                              ),
                            ),
                          ),
                        ],
                        lineTouchData: LineTouchData(
                          touchTooltipData: LineTouchTooltipData(
                            tooltipBgColor: const Color(0xFF2C1A0E),
                            tooltipRoundedRadius: 8,
                            getTooltipItems: (spots) => spots
                                .map(
                                  (s) => LineTooltipItem(
                                    '${s.y.toStringAsFixed(0)} ر.س',
                                    GoogleFonts.plusJakartaSans(
                                      fontSize: 11,
                                      color: Colors.white,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                )
                                .toList(),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),
            // Recent transactions
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Text('آخر المعاملات', style: theme.textTheme.titleSmall),
            ),
            const SizedBox(height: 8),
            ...List.generate(
              _transactionMaps.length,
              (i) => _TransactionRow(tx: _transactionMaps[i]),
            ),
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }

  Widget _buildModuleHeader(ThemeData theme) {
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 14, 12, 14),
      decoration: const BoxDecoration(
        color: Color(0xFFDBEAFE),
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(15),
          topRight: Radius.circular(15),
        ),
      ),
      child: Row(
        children: [
          const Icon(
            Icons.bar_chart_rounded,
            size: 20,
            color: Color(0xFF1D4ED8),
          ),
          const SizedBox(width: 8),
          Text(
            'تفاصيل المبيعات',
            style: GoogleFonts.plusJakartaSans(
              fontSize: 15,
              fontWeight: FontWeight.w700,
              color: const Color(0xFF1D4ED8),
            ),
          ),
          const Spacer(),
          IconButton(
            onPressed: widget.onClose,
            icon: const Icon(
              Icons.close_rounded,
              size: 18,
              color: Color(0xFF1D4ED8),
            ),
            padding: const EdgeInsets.all(4),
            constraints: const BoxConstraints(),
          ),
        ],
      ),
    );
  }
}

class _TransactionRow extends StatelessWidget {
  final Map<String, dynamic> tx;

  const _TransactionRow({required this.tx});

  @override
  Widget build(BuildContext context) {
    final isDebt = tx['type'] == 'debt';
    return Container(
      margin: const EdgeInsets.fromLTRB(16, 0, 16, 8),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: isDebt
            ? AppTheme.warningContainer.withAlpha(128)
            : AppTheme.background,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: isDebt ? AppTheme.outlineVariant : AppTheme.outlineVariant,
        ),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(6),
            decoration: BoxDecoration(
              color: isDebt
                  ? AppTheme.warningContainer
                  : AppTheme.successContainer,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(
              isDebt
                  ? Icons.person_add_alt_1_rounded
                  : Icons.check_circle_outline_rounded,
              size: 14,
              color: isDebt ? AppTheme.warning : AppTheme.success,
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(
                      tx['id'] as String,
                      style: GoogleFonts.plusJakartaSans(
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                        color: AppTheme.onSurface,
                        fontFeatures: const [FontFeature.tabularFigures()],
                      ),
                    ),
                    const SizedBox(width: 6),
                    StatusBadgeWidget(
                      label: isDebt ? 'دين' : 'مكتمل',
                      status: isDebt
                          ? BadgeStatus.warning
                          : BadgeStatus.success,
                    ),
                  ],
                ),
                const SizedBox(height: 2),
                Text(
                  tx['items'] as String,
                  style: GoogleFonts.plusJakartaSans(
                    fontSize: 11,
                    color: AppTheme.onSurfaceVariant,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                Text(
                  tx['worker'] as String,
                  style: GoogleFonts.plusJakartaSans(
                    fontSize: 10,
                    color: AppTheme.outline,
                  ),
                ),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                '${(tx['amount'] as double).toStringAsFixed(1)} ر.س',
                style: GoogleFonts.plusJakartaSans(
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                  color: isDebt ? AppTheme.warning : AppTheme.primary,
                  fontFeatures: const [FontFeature.tabularFigures()],
                ),
              ),
              Text(
                tx['time'] as String,
                style: GoogleFonts.plusJakartaSans(
                  fontSize: 10,
                  color: AppTheme.outline,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
