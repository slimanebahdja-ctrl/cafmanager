import 'package:google_fonts/google_fonts.dart';

import '../../core/app_export.dart';
import './widgets/manager_debts_module_widget.dart';
import './widgets/manager_inventory_module_widget.dart';
import './widgets/manager_kpi_row_widget.dart';
import './widgets/manager_menu_module_widget.dart';
import './widgets/manager_module_grid_widget.dart';
import './widgets/manager_sales_module_widget.dart';

class ManagerDashboardScreen extends StatefulWidget {
  const ManagerDashboardScreen({super.key});

  @override
  State<ManagerDashboardScreen> createState() => _ManagerDashboardScreenState();
}

class _ManagerDashboardScreenState extends State<ManagerDashboardScreen>
    with TickerProviderStateMixin {
  // TODO: Replace with Riverpod/Bloc for production
  String? _activeModule;
  bool _isSyncing = false;
  String _lastUpdated = '23:58';

  late AnimationController _syncController;
  late AnimationController _headerController;
  late Animation<double> _headerFade;

  // Mock KPI data
  final double _dailyRevenue = 1847.50;
  final int _transactionCount = 34;
  final double _totalDebt = 342.00;
  final int _lowStockCount = 3;

  @override
  void initState() {
    super.initState();
    _syncController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    )..repeat();

    _headerController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 500),
    )..forward();
    _headerFade = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _headerController, curve: Curves.easeOut),
    );
  }

  @override
  void dispose() {
    _syncController.dispose();
    _headerController.dispose();
    super.dispose();
  }

  Future<void> _handleRefresh() async {
    setState(() => _isSyncing = true);
    // TODO: Replace with real cloud data fetch
    await Future.delayed(const Duration(milliseconds: 1500));
    setState(() {
      _isSyncing = false;
      _lastUpdated = TimeOfDay.now().format(context);
    });
  }

  void _openModule(String module) {
    setState(() {
      _activeModule = _activeModule == module ? null : module;
    });
  }

  Widget _buildModuleDetail(ThemeData theme) {
    switch (_activeModule) {
      case 'sales':
        return ManagerSalesModuleWidget(onClose: () => _openModule('sales'));
      case 'inventory':
        return ManagerInventoryModuleWidget(
          onClose: () => _openModule('inventory'),
        );
      case 'debts':
        return ManagerDebtsModuleWidget(onClose: () => _openModule('debts'));
      case 'menu':
        return ManagerMenuModuleWidget(onClose: () => _openModule('menu'));
      default:
        return const SizedBox.shrink();
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final size = MediaQuery.of(context).size;
    final isTablet = size.width >= 600;

    return Scaffold(
      backgroundColor: AppTheme.background,
      body: SafeArea(
        child: isTablet ? _buildTabletLayout(theme) : _buildPhoneLayout(theme),
      ),
    );
  }

  Widget _buildPhoneLayout(ThemeData theme) {
    return RefreshIndicator(
      onRefresh: _handleRefresh,
      color: AppTheme.primary,
      child: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(child: _buildHeader(theme)),
          SliverToBoxAdapter(
            child: ManagerKpiRowWidget(
              dailyRevenue: _dailyRevenue,
              transactionCount: _transactionCount,
              totalDebt: _totalDebt,
              lowStockCount: _lowStockCount,
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 4),
              child: Text(
                'الوحدات الإدارية',
                style: theme.textTheme.titleMedium,
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: ManagerModuleGridWidget(
              activeModule: _activeModule,
              onModuleTap: _openModule,
            ),
          ),
          if (_activeModule != null)
            SliverToBoxAdapter(
              child: AnimatedSwitcher(
                duration: const Duration(milliseconds: 300),
                transitionBuilder: (child, anim) => FadeTransition(
                  opacity: anim,
                  child: SlideTransition(
                    position: Tween<Offset>(
                      begin: const Offset(0, 0.05),
                      end: Offset.zero,
                    ).animate(anim),
                    child: child,
                  ),
                ),
                child: _buildModuleDetail(theme),
              ),
            ),
          const SliverToBoxAdapter(child: SizedBox(height: 24)),
        ],
      ),
    );
  }

  Widget _buildTabletLayout(ThemeData theme) {
    return Row(
      children: [
        // Left: header + KPIs + module grid
        Expanded(
          flex: 5,
          child: RefreshIndicator(
            onRefresh: _handleRefresh,
            color: AppTheme.primary,
            child: CustomScrollView(
              slivers: [
                SliverToBoxAdapter(child: _buildHeader(theme)),
                SliverToBoxAdapter(
                  child: ManagerKpiRowWidget(
                    dailyRevenue: _dailyRevenue,
                    transactionCount: _transactionCount,
                    totalDebt: _totalDebt,
                    lowStockCount: _lowStockCount,
                  ),
                ),
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(16, 8, 16, 4),
                    child: Text(
                      'الوحدات الإدارية',
                      style: theme.textTheme.titleMedium,
                    ),
                  ),
                ),
                SliverToBoxAdapter(
                  child: ManagerModuleGridWidget(
                    activeModule: _activeModule,
                    onModuleTap: _openModule,
                    crossAxisCount: 3,
                  ),
                ),
                const SliverToBoxAdapter(child: SizedBox(height: 24)),
              ],
            ),
          ),
        ),
        // Right: module detail
        if (_activeModule != null)
          Container(width: 1, color: AppTheme.outlineVariant),
        if (_activeModule != null)
          Expanded(
            flex: 5,
            child: AnimatedSwitcher(
              duration: const Duration(milliseconds: 280),
              child: _buildModuleDetail(theme),
            ),
          ),
      ],
    );
  }

  Widget _buildHeader(ThemeData theme) {
    return FadeTransition(
      opacity: _headerFade,
      child: Container(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 12),
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xFF4A2810), Color(0xFF6B3F1A)],
          ),
        ),
        child: Row(
          children: [
            Container(
              width: 42,
              height: 42,
              decoration: BoxDecoration(
                color: Colors.white.withAlpha(38),
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.coffee_rounded,
                color: Colors.white,
                size: 22,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'لوحة المدير',
                    style: GoogleFonts.plusJakartaSans(
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                      color: Colors.white,
                    ),
                  ),
                  Row(
                    children: [
                      _isSyncing
                          ? RotationTransition(
                              turns: _syncController,
                              child: const Icon(
                                Icons.sync_rounded,
                                color: Color(0xFF4ADE80),
                                size: 13,
                              ),
                            )
                          : const Icon(
                              Icons.cloud_done_rounded,
                              color: Color(0xFF4ADE80),
                              size: 13,
                            ),
                      const SizedBox(width: 4),
                      Text(
                        _isSyncing
                            ? 'يتم المزامنة...'
                            : 'آخر تحديث: $_lastUpdated',
                        style: GoogleFonts.plusJakartaSans(
                          fontSize: 11,
                          color: Colors.white.withAlpha(191),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            // Logout
            IconButton(
              onPressed: () => Navigator.pushNamedAndRemoveUntil(
                context,
                AppRoutes.signUpLoginScreen,
                (_) => false,
              ),
              icon: const Icon(
                Icons.logout_rounded,
                color: Colors.white,
                size: 20,
              ),
              tooltip: 'تسجيل الخروج',
            ),
          ],
        ),
      ),
    );
  }
}
