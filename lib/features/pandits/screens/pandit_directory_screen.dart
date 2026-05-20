import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../core/theme/app_theme.dart';
import '../providers/pandit_provider.dart';
import '../widgets/pandit_card.dart';

class PanditDirectoryScreen extends StatefulWidget {
  const PanditDirectoryScreen({super.key});

  @override
  State<PanditDirectoryScreen> createState() => _PanditDirectoryScreenState();
}

class _PanditDirectoryScreenState extends State<PanditDirectoryScreen> {
  final _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<PanditProvider>().load();
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<PanditProvider>(
      builder: (context, provider, _) {
        return Scaffold(
          backgroundColor: const Color(0xFFEEFCFD),
          body: SafeArea(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // ── White header with brand name ────────────────────
                _BrandHeader(),
                // ── Search bar ──────────────────────────────────────
                _SearchBarWidget(
                  controller: _searchController,
                  onChanged: provider.setSearch,
                ),
                // ── Filter chips ────────────────────────────────────
                _FilterRow(provider: provider),
                // ── List ────────────────────────────────────────────
                Expanded(
                  child: provider.isLoading
                      ? const Center(child: CircularProgressIndicator())
                      : provider.pandits.isEmpty
                      ? _EmptyState(category: provider.selectedCategory)
                      : ListView.builder(
                          padding: const EdgeInsets.fromLTRB(
                            AppSpacing.md,
                            AppSpacing.sm,
                            AppSpacing.md,
                            AppSpacing.md,
                          ),
                          itemCount: provider.pandits.length,
                          itemBuilder: (context, index) => Padding(
                            padding: const EdgeInsets.only(
                              bottom: AppSpacing.md,
                            ),
                            child: PanditCard(pandit: provider.pandits[index]),
                          ),
                        ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

// ── Brand header ─────────────────────────────────────────────────────────────
class _BrandHeader extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.md,
        vertical: 12,
      ),
      child: Row(
        children: [
          // Brand logo + name
          Icon(Icons.location_on, color: AppColors.primary, size: 20),
          const SizedBox(width: 4),
          Text(
            'VirtualPandit',
            style: AppTextStyles.headlineMd().copyWith(
              color: AppColors.primary,
              fontWeight: FontWeight.w700,
            ),
          ),
          const Spacer(),
          // Location + account
          Text(
            'New Delhi',
            style: AppTextStyles.labelLg().copyWith(color: AppColors.onSurface),
          ),
          const SizedBox(width: 4),
          Icon(Icons.location_on_outlined, color: AppColors.primary, size: 16),
          const SizedBox(width: 8),
          CircleAvatar(
            radius: 16,
            backgroundColor: AppColors.surfaceContainerHigh,
            child: Icon(
              Icons.person_outline,
              size: 18,
              color: AppColors.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }
}

// ── Always-visible search bar ─────────────────────────────────────────────────
class _SearchBarWidget extends StatelessWidget {
  final TextEditingController controller;
  final ValueChanged<String> onChanged;

  const _SearchBarWidget({required this.controller, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.md,
        0,
        AppSpacing.md,
        AppSpacing.sm,
      ),
      child: TextField(
        controller: controller,
        onChanged: onChanged,
        style: AppTextStyles.bodyMd(),
        decoration: InputDecoration(
          filled: true,
          fillColor: const Color(0xFFF3F4F5),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(AppRadius.full),
            borderSide: BorderSide.none,
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(AppRadius.full),
            borderSide: BorderSide.none,
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(AppRadius.full),
            borderSide: const BorderSide(color: AppColors.primary, width: 1.5),
          ),
          contentPadding: const EdgeInsets.symmetric(
            vertical: 12,
            horizontal: 20,
          ),
          prefixIcon: const Icon(
            Icons.search,
            color: AppColors.onSurfaceVariant,
          ),
          hintText: 'Search for Puja or Pandit...',
          hintStyle: AppTextStyles.bodyMd().copyWith(
            color: AppColors.onSurfaceVariant,
          ),
        ),
      ),
    );
  }
}

class _FilterRow extends StatelessWidget {
  final PanditProvider provider;
  const _FilterRow({required this.provider});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.md,
        0,
        AppSpacing.md,
        AppSpacing.md,
      ),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          children: PanditProvider.categories.map((cat) {
            final isSelected = provider.selectedCategory == cat;
            return Padding(
              padding: const EdgeInsets.only(right: AppSpacing.sm),
              child: _FilterPill(
                label: cat,
                isSelected: isSelected,
                onTap: () => provider.setCategory(cat),
              ),
            );
          }).toList(),
        ),
      ),
    );
  }
}

class _FilterPill extends StatelessWidget {
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  const _FilterPill({
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 9),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.primary : Colors.white,
          borderRadius: BorderRadius.circular(AppRadius.full),
          border: Border.all(
            color: isSelected ? AppColors.primary : const Color(0xFFD0D0D0),
            width: 1.5,
          ),
        ),
        child: Text(
          label,
          style: AppTextStyles.labelLg().copyWith(
            color: isSelected ? Colors.white : AppColors.onSurface,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }
}

class _EmptyState extends StatelessWidget {
  final String category;
  const _EmptyState({required this.category});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.xl),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.person_search,
              size: 72,
              color: AppColors.outlineVariant,
            ),
            const SizedBox(height: AppSpacing.md),
            Text(
              category == 'All'
                  ? 'No pandits found'
                  : 'No Pandits found for "$category" in your area',
              style: AppTextStyles.bodyMd().copyWith(
                color: AppColors.onSurfaceVariant,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
