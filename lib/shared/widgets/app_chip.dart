import 'package:flutter/material.dart';
import '../../core/theme/app_theme.dart';

enum AppChipVariant { primary, secondary, success, muted }

class AppChip extends StatelessWidget {
  final String label;
  final AppChipVariant variant;
  final bool isSelected;
  final VoidCallback? onTap;

  const AppChip({
    super.key,
    required this.label,
    this.variant = AppChipVariant.primary,
    this.isSelected = false,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final (bg, fg) = switch (variant) {
      AppChipVariant.primary => (
        AppColors.primaryContainer,
        AppColors.onPrimaryContainer,
      ),
      AppChipVariant.secondary => (
        AppColors.secondaryContainer,
        AppColors.onSecondaryContainer,
      ),
      AppChipVariant.success => (const Color(0xFFD4EFDF), AppColors.success),
      AppChipVariant.muted => (
        AppColors.surfaceContainerHigh,
        AppColors.onSurfaceVariant,
      ),
    };

    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.sm + 4,
          vertical: AppSpacing.xs,
        ),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.primary : bg,
          borderRadius: BorderRadius.circular(AppRadius.full),
        ),
        child: Text(
          label,
          style: AppTextStyles.labelSm().copyWith(
            color: isSelected ? AppColors.onPrimary : fg,
            fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
          ),
        ),
      ),
    );
  }
}
