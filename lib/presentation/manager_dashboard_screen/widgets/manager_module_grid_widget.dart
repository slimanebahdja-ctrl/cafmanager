import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../theme/app_theme.dart';

class ManagerModuleGridWidget extends StatefulWidget {
  final String? activeModule;
  final ValueChanged<String> onModuleTap;
  final int crossAxisCount;

  const ManagerModuleGridWidget({
    super.key,
    required this.activeModule,
    required this.onModuleTap,
    this.crossAxisCount = 2,
  });

  @override
  State<ManagerModuleGridWidget> createState() =>
      _ManagerModuleGridWidgetState();
}

class _ManagerModuleGridWidgetState extends State<ManagerModuleGridWidget>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late List<Animation<double>> _anims;

  static const List<Map<String, dynamic>> _modules = [
    {
      'id': 'sales',
      'label': 'المبيعات',
      'icon': Icons.bar_chart_rounded,
      'color': Color(0xFF1D4ED8),
      'bg': Color(0xFFDBEAFE),
      'badge': null,
    },
    {
      'id': 'inventory',
      'label': 'المخزون',
      'icon': Icons.inventory_2_rounded,
      'color': Color(0xFF2D7A4F),
      'bg': Color(0xFFDCF5E8),
      'badge': '3',
    },
    {
      'id': 'debts',
      'label': 'الديون',
      'icon': Icons.account_balance_wallet_rounded,
      'color': Color(0xFFB45309),
      'bg': Color(0xFFFEF3C7),
      'badge': '5',
    },
    {
      'id': 'menu',
      'label': 'قائمة المنتجات',
      'icon': Icons.restaurant_menu_rounded,
      'color': Color(0xFF6B3F1A),
      'bg': Color(0xFFF5E6D3),
      'badge': null,
    },
    {
      'id': 'reports',
      'label': 'التقارير',
      'icon': Icons.analytics_rounded,
      'color': Color(0xFF7C3AED),
      'bg': Color(0xFFEDE9FE),
      'badge': null,
    },
    {
      'id': 'settings',
      'label': 'الإعدادات',
      'icon': Icons.settings_rounded,
      'color': Color(0xFF475569),
      'bg': Color(0xFFF1F5F9),
      'badge': null,
    },
  ];

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    );
    _anims = List.generate(_modules.length, (i) {
      final start = (i * 60).clamp(0, 400) / 1000.0;
      final end = (start + 0.5).clamp(0.0, 1.0);
      return Tween<double>(begin: 0.0, end: 1.0).animate(
        CurvedAnimation(
          parent: _controller,
          curve: Interval(start, end, curve: Curves.easeOutBack),
        ),
      );
    });
    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: GridView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: widget.crossAxisCount,
          crossAxisSpacing: 10,
          mainAxisSpacing: 10,
          childAspectRatio: widget.crossAxisCount == 3 ? 1.1 : 1.4,
        ),
        itemCount: _modules.length,
        itemBuilder: (context, i) {
          final mod = _modules[i];
          final isActive = widget.activeModule == mod['id'];
          return ScaleTransition(
            scale: _anims[i],
            child: FadeTransition(
              opacity: _anims[i],
              child: _ModuleTile(
                module: mod,
                isActive: isActive,
                onTap: () {
                  HapticFeedback.selectionClick();
                  widget.onModuleTap(mod['id'] as String);
                },
              ),
            ),
          );
        },
      ),
    );
  }
}

class _ModuleTile extends StatefulWidget {
  final Map<String, dynamic> module;
  final bool isActive;
  final VoidCallback onTap;

  const _ModuleTile({
    required this.module,
    required this.isActive,
    required this.onTap,
  });

  @override
  State<_ModuleTile> createState() => _ModuleTileState();
}

class _ModuleTileState extends State<_ModuleTile>
    with SingleTickerProviderStateMixin {
  late AnimationController _press;
  late Animation<double> _scale;

  @override
  void initState() {
    super.initState();
    _press = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 100),
    );
    _scale = Tween<double>(
      begin: 1.0,
      end: 0.94,
    ).animate(CurvedAnimation(parent: _press, curve: Curves.easeInOut));
  }

  @override
  void dispose() {
    _press.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final color = widget.module['color'] as Color;
    final bg = widget.module['bg'] as Color;
    final badge = widget.module['badge'] as String?;

    return ScaleTransition(
      scale: _scale,
      child: GestureDetector(
        onTapDown: (_) => _press.forward(),
        onTapUp: (_) {
          _press.reverse();
          widget.onTap();
        },
        onTapCancel: () => _press.reverse(),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 220),
          curve: Curves.easeOutCubic,
          decoration: BoxDecoration(
            color: widget.isActive ? color : AppTheme.surface,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: widget.isActive ? color : AppTheme.outlineVariant,
              width: widget.isActive ? 2 : 1,
            ),
            boxShadow: [
              BoxShadow(
                color: widget.isActive
                    ? color.withAlpha(64)
                    : Colors.black.withAlpha(13),
                blurRadius: widget.isActive ? 12 : 6,
                offset: const Offset(0, 3),
              ),
            ],
          ),
          child: Stack(
            children: [
              Padding(
                padding: const EdgeInsets.all(14),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: widget.isActive
                            ? Colors.white.withAlpha(51)
                            : bg,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Icon(
                        widget.module['icon'] as IconData,
                        size: 24,
                        color: widget.isActive ? Colors.white : color,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      widget.module['label'] as String,
                      textAlign: TextAlign.center,
                      style: GoogleFonts.plusJakartaSans(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: widget.isActive
                            ? Colors.white
                            : AppTheme.onSurface,
                      ),
                    ),
                  ],
                ),
              ),
              if (badge != null)
                Positioned(
                  top: 8,
                  right: 8,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 6,
                      vertical: 2,
                    ),
                    decoration: BoxDecoration(
                      color: widget.isActive ? Colors.white : AppTheme.error,
                      borderRadius: BorderRadius.circular(100),
                    ),
                    child: Text(
                      badge,
                      style: GoogleFonts.plusJakartaSans(
                        fontSize: 10,
                        fontWeight: FontWeight.w700,
                        color: widget.isActive ? AppTheme.error : Colors.white,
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
