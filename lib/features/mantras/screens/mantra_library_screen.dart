import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../../navigation/app_router.dart';
import '../providers/mantra_provider.dart';

// Category visual config (gradient + icon)
const _categoryVisuals = {
  'morning-prayers': _CategoryVisual(
    gradientStart: Color(0xFFFF8C00),
    gradientEnd: Color(0xFFE85D00),
    icon: Icons.wb_sunny_outlined,
  ),
  'festival-pujas': _CategoryVisual(
    gradientStart: Color(0xFFD94F00),
    gradientEnd: Color(0xFF9C1F00),
    icon: Icons.local_fire_department_outlined,
  ),
  'navagraha-shanti': _CategoryVisual(
    gradientStart: Color(0xFF1A237E),
    gradientEnd: Color(0xFF283593),
    icon: Icons.star_outline,
  ),
  'daily-chants': _CategoryVisual(
    gradientStart: Color(0xFF00695C),
    gradientEnd: Color(0xFF004D40),
    icon: Icons.self_improvement_outlined,
  ),
};

class MantraLibraryScreen extends StatefulWidget {
  const MantraLibraryScreen({super.key});

  @override
  State<MantraLibraryScreen> createState() => _MantraLibraryScreenState();
}

class _MantraLibraryScreenState extends State<MantraLibraryScreen> {
  final _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<MantraProvider>().load();
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<MantraProvider>(
      builder: (context, provider, _) {
        return Scaffold(
          backgroundColor: const Color(0xFFEEFCFD),
          body: SafeArea(
            child: Column(
              children: [
                // ── White header (title only) ─────────────────────────
                _LibraryHeader(),

                // ── Body: search + categories scroll together ─────────
                Expanded(
                  child: provider.isLoading
                      ? const Center(child: CircularProgressIndicator())
                      : CustomScrollView(
                          slivers: [
                            // Search bar scrolls with content
                            SliverToBoxAdapter(
                              child: Padding(
                                padding: const EdgeInsets.fromLTRB(
                                  16,
                                  16,
                                  16,
                                  4,
                                ),
                                child: _SearchBar(
                                  controller: _searchController,
                                  onChanged: provider.setSearch,
                                ),
                              ),
                            ),
                            // Categories or search results
                            if (provider.isSearching)
                              SliverPadding(
                                padding: const EdgeInsets.fromLTRB(
                                  16,
                                  8,
                                  16,
                                  16,
                                ),
                                sliver: _SearchResultsSliver(
                                  results: provider.searchResults,
                                  query: _searchController.text,
                                ),
                              )
                            else
                              SliverPadding(
                                padding: const EdgeInsets.fromLTRB(
                                  16,
                                  8,
                                  16,
                                  16,
                                ),
                                sliver: _CategorySliver(
                                  categories: provider.categories,
                                ),
                              ),
                          ],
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

// ── Header ────────────────────────────────────────────────────────────────────
class _LibraryHeader extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(
        children: [
          const Icon(Icons.location_on, color: Color(0xFFE67E22), size: 20),
          const SizedBox(width: 4),
          const Expanded(
            child: Text(
              'Mantra Library',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Color(0xFFE67E22),
                fontWeight: FontWeight.w700,
                fontSize: 18,
              ),
            ),
          ),
          CircleAvatar(
            radius: 16,
            backgroundColor: const Color(0xFFEEEEEE),
            child: Icon(
              Icons.person_outline,
              size: 18,
              color: Colors.grey[600],
            ),
          ),
        ],
      ),
    );
  }
}

// ── Search bar ────────
class _SearchBar extends StatelessWidget {
  final TextEditingController controller;
  final ValueChanged<String> onChanged;

  const _SearchBar({required this.controller, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      onChanged: onChanged,
      style: const TextStyle(fontSize: 15, color: Color(0xFF1A1A1A)),
      decoration: InputDecoration(
        filled: true,
        fillColor: Colors.white,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(999),
          borderSide: BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(999),
          borderSide: BorderSide.none,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(999),
          borderSide: const BorderSide(color: Color(0xFFE67E22), width: 1.5),
        ),
        contentPadding: const EdgeInsets.symmetric(
          vertical: 12,
          horizontal: 20,
        ),
        prefixIcon: const Icon(
          Icons.search,
          color: Color(0xFF888888),
          size: 20,
        ),
        hintText: 'Search mantras or deities...',
        hintStyle: const TextStyle(color: Color(0xFFAAAAAA), fontSize: 14),
      ),
    );
  }
}

// ── Category sliver ─────────
class _CategorySliver extends StatelessWidget {
  final List categories;
  const _CategorySliver({required this.categories});

  @override
  Widget build(BuildContext context) {
    if (categories.isEmpty) {
      return const SliverToBoxAdapter(
        child: Center(
          child: Text(
            'No categories',
            style: TextStyle(color: Color(0xFF888888)),
          ),
        ),
      );
    }
    return SliverList.separated(
      itemCount: categories.length,
      separatorBuilder: (ctx, idx) => const SizedBox(height: 12),
      itemBuilder: (context, index) =>
          _CategoryCard(category: categories[index]),
    );
  }
}

class _CategoryCard extends StatelessWidget {
  final dynamic category;
  const _CategoryCard({required this.category});

  @override
  Widget build(BuildContext context) {
    final visual =
        _categoryVisuals[category.id] ??
        const _CategoryVisual(
          gradientStart: Color(0xFFE67E22),
          gradientEnd: Color(0xFFB85A00),
          icon: Icons.music_note_outlined,
        );

    return GestureDetector(
      onTap: () => context.push(
        AppRoutes.mantraCategoryPath,
        extra: {'categoryId': category.id, 'categoryName': category.name},
      ),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Row(
          children: [
            // ── Gradient thumbnail ─────────
            Container(
              width: 72,
              height: 72,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [visual.gradientStart, visual.gradientEnd],
                ),
                borderRadius: const BorderRadius.horizontal(
                  left: Radius.circular(16),
                ),
              ),
              child: Icon(visual.icon, color: Colors.white, size: 32),
            ),

            const SizedBox(width: 16),

            // ── Text ──────────
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    category.name as String,
                    style: const TextStyle(
                      fontWeight: FontWeight.w700,
                      fontSize: 16,
                      color: Color(0xFF1A1A1A),
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '${category.displayCount} Mantras',
                    style: const TextStyle(
                      fontSize: 13,
                      color: Color(0xFF888888),
                    ),
                  ),
                ],
              ),
            ),

            const Padding(
              padding: EdgeInsets.only(right: 16),
              child: Icon(
                Icons.chevron_right,
                color: Color(0xFFCCCCCC),
                size: 22,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ── Search results sliver ───────
class _SearchResultsSliver extends StatelessWidget {
  final List results;
  final String query;

  const _SearchResultsSliver({required this.results, required this.query});

  @override
  Widget build(BuildContext context) {
    if (results.isEmpty) {
      return SliverToBoxAdapter(
        child: Center(
          child: Text(
            'No mantras found for "$query"',
            style: const TextStyle(color: Color(0xFF888888), fontSize: 14),
          ),
        ),
      );
    }
    return SliverList.separated(
      itemCount: results.length,
      separatorBuilder: (ctx, idx) => const SizedBox(height: 12),
      itemBuilder: (context, index) {
        final m = results[index];
        return GestureDetector(
          onTap: () => context.push(AppRoutes.mantraPlayerPath(m.id)),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(14),
            ),
            child: Row(
              children: [
                Container(
                  width: 44,
                  height: 44,
                  decoration: BoxDecoration(
                    color: const Color(0xFFFFF1E4),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: const Icon(
                    Icons.music_note,
                    color: Color(0xFFE67E22),
                    size: 22,
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        m.title as String,
                        style: const TextStyle(
                          fontWeight: FontWeight.w700,
                          fontSize: 15,
                          color: Color(0xFF1A1A1A),
                        ),
                      ),
                      Text(
                        m.category as String,
                        style: const TextStyle(
                          fontSize: 12,
                          color: Color(0xFF888888),
                        ),
                      ),
                    ],
                  ),
                ),
                const Icon(
                  Icons.play_circle_outline,
                  color: Color(0xFFE67E22),
                  size: 28,
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

// ── Category visual config (immutable data class) ─────────────────────────────
class _CategoryVisual {
  final Color gradientStart;
  final Color gradientEnd;
  final IconData icon;

  const _CategoryVisual({
    required this.gradientStart,
    required this.gradientEnd,
    required this.icon,
  });
}
