import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../core/models/pandit_model.dart';
import '../../../core/theme/app_theme.dart';
import '../../../navigation/app_router.dart';

class PanditCard extends StatelessWidget {
  final PanditModel pandit;
  const PanditCard({super.key, required this.pandit});

  @override
  Widget build(BuildContext context) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        // ── Card body ────────────────────────────────────────────────
        Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(AppRadius.lg),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withAlpha(12),
                blurRadius: 8,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Top section: photo + info
              Padding(
                padding: const EdgeInsets.fromLTRB(
                  AppSpacing.md,
                  AppSpacing.md,
                  AppSpacing.md,
                  AppSpacing.sm,
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // ── Circular photo ────────────────────────────
                    _PanditPhoto(name: pandit.name, photoUrl: pandit.photoUrl),
                    const SizedBox(width: AppSpacing.md),

                    // ── Info column ───────────────────────────────
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Name — leave space for corner badge
                          Padding(
                            padding: const EdgeInsets.only(right: 72),
                            child: Text(
                              pandit.name,
                              style: AppTextStyles.headlineMd().copyWith(
                                fontWeight: FontWeight.w700,
                              ),
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                          const SizedBox(height: 6),

                          // Rating + puja count
                          Row(
                            children: [
                              const Icon(
                                Icons.star,
                                size: 14,
                                color: AppColors.primary,
                              ),
                              const SizedBox(width: 3),
                              Text(
                                '${pandit.rating} (${pandit.pujaCount}+ Pujas)',
                                style: AppTextStyles.labelSm().copyWith(
                                  color: AppColors.onSurfaceVariant,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 8),

                          // Service chips (max 2)
                          Wrap(
                            spacing: 6,
                            runSpacing: 6,
                            children: pandit.services
                                .take(2)
                                .map((s) => _ServiceChip(label: s))
                                .toList(),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              // ── Divider line ──────────────────────────────────────
              const Divider(height: 1, thickness: 1, color: Color(0xFFF0F0F0)),

              // ── Footer: distance + View Profile ──────────────────
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.md,
                  vertical: 10,
                ),
                child: Row(
                  children: [
                    const Icon(
                      Icons.location_on_outlined,
                      size: 14,
                      color: AppColors.onSurfaceVariant,
                    ),
                    const SizedBox(width: 3),
                    Text(
                      '${pandit.distanceKm} km away',
                      style: AppTextStyles.labelSm().copyWith(
                        color: AppColors.onSurfaceVariant,
                      ),
                    ),
                    const Spacer(),
                    // Compact "View Profile" button — right-aligned
                    SizedBox(
                      height: 36,
                      child: ElevatedButton(
                        onPressed: () => context.push(
                          AppRoutes.panditProfilePath(pandit.id),
                        ),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.primary,
                          foregroundColor: Colors.white,
                          elevation: 0,
                          padding: const EdgeInsets.symmetric(
                            horizontal: AppSpacing.md,
                          ),
                          minimumSize: Size.zero,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(AppRadius.md),
                          ),
                        ),
                        child: Text(
                          'View Profile',
                          style: AppTextStyles.labelLg().copyWith(
                            color: Colors.white,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),

        // ── Corner badge: Verified (orange) or Available Now (green) ──
        if (pandit.verified || pandit.availableNow)
          Positioned(
            top: 0,
            right: 0,
            child: pandit.availableNow
                ? _CornerBadge(label: 'Available Now', color: AppColors.success)
                : _CornerBadge(label: 'Verified', color: AppColors.primary),
          ),
      ],
    );
  }
}

// ── Corner badge (top-right of card) ─────────────────────────────────────────
class _CornerBadge extends StatelessWidget {
  final String label;
  final Color color;

  const _CornerBadge({required this.label, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: color,
        borderRadius: const BorderRadius.only(
          topRight: Radius.circular(AppRadius.lg),
          bottomLeft: Radius.circular(AppRadius.md),
        ),
      ),
      child: Text(
        label,
        style: AppTextStyles.labelSm().copyWith(
          color: Colors.white,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}

// ── Circular photo with network image + initials fallback ────────
class _PanditPhoto extends StatelessWidget {
  final String name;
  final String photoUrl;

  const _PanditPhoto({required this.name, required this.photoUrl});

  String get _initials {
    final parts = name
        .trim()
        .split(' ')
        .where((p) => !p.endsWith('.'))
        .toList();
    if (parts.length >= 2) return '${parts[0][0]}${parts[1][0]}'.toUpperCase();
    return parts.isNotEmpty ? parts[0][0].toUpperCase() : '?';
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 64,
      height: 64,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: AppColors.primaryContainer,
      ),
      clipBehavior: Clip.antiAlias,
      child: photoUrl.isNotEmpty
          ? Image.network(
              photoUrl,
              fit: BoxFit.cover,
              errorBuilder: (ctx, err, stack) =>
                  _InitialsFallback(initials: _initials),
              loadingBuilder: (ctx, child, progress) =>
                  progress == null ? child : _LoadingPlaceholder(),
            )
          : _InitialsFallback(initials: _initials),
    );
  }
}

class _InitialsFallback extends StatelessWidget {
  final String initials;
  const _InitialsFallback({required this.initials});

  @override
  Widget build(BuildContext context) => Center(
    child: Text(
      initials,
      style: AppTextStyles.headlineMd().copyWith(
        color: AppColors.onPrimaryContainer,
        fontWeight: FontWeight.w700,
      ),
    ),
  );
}

class _LoadingPlaceholder extends StatelessWidget {
  @override
  Widget build(BuildContext context) => Container(
    color: AppColors.surfaceContainerLow,
    child: const Center(
      child: SizedBox(
        width: 18,
        height: 18,
        child: CircularProgressIndicator(strokeWidth: 2),
      ),
    ),
  );
}

// ── Small service chip (orange bg, dark orange text) ─────────────────────────
class _ServiceChip extends StatelessWidget {
  final String label;
  const _ServiceChip({required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: AppColors.primaryContainer,
        borderRadius: BorderRadius.circular(AppRadius.full),
      ),
      child: Text(
        label,
        style: AppTextStyles.labelSm().copyWith(
          color: AppColors.onPrimaryContainer,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }
}
