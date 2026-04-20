import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../theme/app_theme.dart';

class PosCategoryBarWidget extends StatelessWidget {
  final String selectedCategory;
  final ValueChanged<String> onCategorySelected;

  const PosCategoryBarWidget({
    super.key,
    required this.selectedCategory,
    required this.onCategorySelected,
  });

  static const List<Map<String, dynamic>> _categories = [
    {'id': 'all', 'label': 'الكل', 'icon': Icons.grid_view_rounded},
    {'id': 'coffee', 'label': 'قهوة', 'icon': Icons.coffee_rounded},
    {'id': 'hot', 'label': 'مشروبات ساخنة', 'icon': Icons.local_cafe_rounded},
    {'id': 'cold', 'label': 'مشروبات باردة', 'icon': Icons.local_drink_rounded},
    {'id': 'food', 'label': 'أكل', 'icon': Icons.lunch_dining_rounded},
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 52,
      color: AppTheme.surface,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        itemCount: _categories.length,
        separatorBuilder: (_, __) => const SizedBox(width: 8),
        itemBuilder: (context, i) {
          final cat = _categories[i];
          final isSelected = selectedCategory == cat['id'];
          return GestureDetector(
            onTap: () => onCategorySelected(cat['id'] as String),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              curve: Curves.easeOutCubic,
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
              decoration: BoxDecoration(
                color: isSelected ? AppTheme.primary : AppTheme.surfaceVariant,
                borderRadius: BorderRadius.circular(100),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    cat['icon'] as IconData,
                    size: 14,
                    color: isSelected
                        ? Colors.white
                        : AppTheme.onSurfaceVariant,
                  ),
                  const SizedBox(width: 5),
                  Text(
                    cat['label'] as String,
                    style: GoogleFonts.plusJakartaSans(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: isSelected
                          ? Colors.white
                          : AppTheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
