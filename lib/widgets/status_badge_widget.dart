import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

enum BadgeStatus { success, warning, error, info, neutral, pending }

class StatusBadgeWidget extends StatelessWidget {
  final String label;
  final BadgeStatus status;
  final double fontSize;

  const StatusBadgeWidget({
    super.key,
    required this.label,
    required this.status,
    this.fontSize = 11,
  });

  Color _bgColor(BuildContext context) {
    switch (status) {
      case BadgeStatus.success:
        return const Color(0xFFDCF5E8);
      case BadgeStatus.warning:
        return const Color(0xFFFEF3C7);
      case BadgeStatus.error:
        return const Color(0xFFFFE4E4);
      case BadgeStatus.info:
        return const Color(0xFFDBEAFE);
      case BadgeStatus.pending:
        return const Color(0xFFF0E6DA);
      case BadgeStatus.neutral:
        return Theme.of(context).colorScheme.surfaceContainerHighest;
    }
  }

  Color _textColor() {
    switch (status) {
      case BadgeStatus.success:
        return const Color(0xFF2D7A4F);
      case BadgeStatus.warning:
        return const Color(0xFFB45309);
      case BadgeStatus.error:
        return const Color(0xFFB91C1C);
      case BadgeStatus.info:
        return const Color(0xFF1D4ED8);
      case BadgeStatus.pending:
        return const Color(0xFF6B3F1A);
      case BadgeStatus.neutral:
        return const Color(0xFF5C4A3A);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: _bgColor(context),
        borderRadius: BorderRadius.circular(100),
      ),
      child: Text(
        label,
        style: GoogleFonts.plusJakartaSans(
          fontSize: fontSize,
          fontWeight: FontWeight.w600,
          color: _textColor(),
          letterSpacing: 0.2,
        ),
      ),
    );
  }
}
