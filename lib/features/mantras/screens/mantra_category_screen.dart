import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../../navigation/app_router.dart';
import '../providers/mantra_provider.dart';

class MantraCategoryScreen extends StatelessWidget {
  final String categoryId;
  final String categoryName;

  const MantraCategoryScreen({
    super.key,
    required this.categoryId,
    required this.categoryName,
  });

  @override
  Widget build(BuildContext context) {
    final category = context
        .read<MantraProvider>()
        .categories
        .firstWhere((c) => c.id == categoryId);

    return Scaffold(
      backgroundColor: const Color(0xFFEEFCFD),
      appBar: AppBar(
        backgroundColor: Colors.white,
        foregroundColor: Colors.black87,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, size: 18),
          onPressed: () => context.pop(),
        ),
        title: Text(
          categoryName,
          style: const TextStyle(
            color: Color(0xFFE67E22),
            fontWeight: FontWeight.w700,
            fontSize: 18,
          ),
        ),
      ),
      body: category.mantras.isEmpty
          ? const Center(
              child: Text(
                'No mantras available',
                style: TextStyle(color: Colors.white54),
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: category.mantras.length,
              itemBuilder: (context, index) {
                final mantra = category.mantras[index];
                return Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: _MantraListTile(
                    title: mantra.title,
                    duration: mantra.formattedDuration,
                    index: index + 1,
                    onTap: () => context
                        .push(AppRoutes.mantraPlayerPath(mantra.id)),
                  ),
                );
              },
            ),
    );
  }
}

class _MantraListTile extends StatelessWidget {
  final String title;
  final String duration;
  final int index;
  final VoidCallback onTap;

  const _MantraListTile({
    required this.title,
    required this.duration,
    required this.index,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(14),
        ),
        child: Row(
          children: [
            Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                color: const Color(0xFFFFF1E4),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Center(
                child: Text(
                  '$index',
                  style: const TextStyle(
                    color: Color(0xFFE67E22),
                    fontWeight: FontWeight.w700,
                    fontSize: 14,
                  ),
                ),
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontWeight: FontWeight.w700,
                      fontSize: 15,
                      color: Color(0xFF1A1A1A),
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    duration,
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
  }
}
