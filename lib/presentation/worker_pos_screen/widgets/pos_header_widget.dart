import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../theme/app_theme.dart';

class PosHeaderWidget extends StatelessWidget {
  final double dailyTotal;
  final int transactionCount;
  final bool isSyncing;
  final AnimationController syncController;
  final VoidCallback onLogout;

  const PosHeaderWidget({
    super.key,
    required this.dailyTotal,
    required this.transactionCount,
    required this.isSyncing,
    required this.syncController,
    required this.onLogout,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
      decoration: const BoxDecoration(color: AppTheme.primary),
      child: Row(
        children: [
          // Logo + title
          const Icon(Icons.coffee_rounded, color: Colors.white, size: 22),
          const SizedBox(width: 8),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'نقطة البيع',
                  style: GoogleFonts.plusJakartaSans(
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                    color: Colors.white,
                  ),
                ),
                Text(
                  'وردية اليوم',
                  style: GoogleFonts.plusJakartaSans(
                    fontSize: 11,
                    color: Colors.white.withAlpha(179),
                  ),
                ),
              ],
            ),
          ),
          // Daily stats
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
            decoration: BoxDecoration(
              color: Colors.white.withAlpha(38),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Row(
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      '${dailyTotal.toStringAsFixed(1)} ر.س',
                      style: GoogleFonts.plusJakartaSans(
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                        color: Colors.white,
                        fontFeatures: const [FontFeature.tabularFigures()],
                      ),
                    ),
                    Text(
                      '$transactionCount طلب',
                      style: GoogleFonts.plusJakartaSans(
                        fontSize: 10,
                        color: Colors.white.withAlpha(191),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          // Sync indicator
          _buildSyncIndicator(),
          const SizedBox(width: 8),
          // Logout
          IconButton(
            onPressed: onLogout,
            icon: const Icon(
              Icons.logout_rounded,
              color: Colors.white,
              size: 20,
            ),
            tooltip: 'تسجيل الخروج',
            padding: const EdgeInsets.all(6),
            constraints: const BoxConstraints(),
          ),
        ],
      ),
    );
  }

  Widget _buildSyncIndicator() {
    if (isSyncing) {
      return RotationTransition(
        turns: syncController,
        child: const Icon(Icons.sync_rounded, color: Colors.white, size: 18),
      );
    }
    return const Icon(
      Icons.cloud_done_rounded,
      color: Color(0xFF4ADE80),
      size: 18,
    );
  }
}
