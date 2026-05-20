import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../core/models/pandit_model.dart';
import '../../../core/services/mock_data_service.dart';
import '../../../shared/widgets/app_button.dart';
import '../../booking/widgets/booking_modal.dart';

class PanditProfileScreen extends StatefulWidget {
  final String panditId;

  const PanditProfileScreen({super.key, required this.panditId});

  @override
  State<PanditProfileScreen> createState() => _PanditProfileScreenState();
}

class _PanditProfileScreenState extends State<PanditProfileScreen> {
  PanditModel? _pandit;
  bool _loading = true;
  bool _expanded = false;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final p = await MockDataService.instance.getPanditById(widget.panditId);

    if (mounted) {
      setState(() {
        _pandit = p;
        _loading = false;
      });
    }
  }

  void _openBookingModal() {
    if (_pandit == null) return;

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => BookingModal(pandit: _pandit!),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (_loading) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    if (_pandit == null) {
      return const Scaffold(body: Center(child: Text('Pandit not found')));
    }

    final p = _pandit!;

    return Scaffold(
      backgroundColor: const Color(0xFFF9F6F3),
      body: Stack(
        children: [
          SingleChildScrollView(
            child: Column(
              children: [
                // TOP HERO — full-cover photo
                SizedBox(
                  height: 300,
                  width: double.infinity,
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      // Full cover photo
                      p.photoUrl.isNotEmpty
                          ? Image.network(
                              p.photoUrl,
                              fit: BoxFit.cover,
                              errorBuilder: (ctx, e, s) =>
                                  _HeroFallback(name: p.name),
                              loadingBuilder: (ctx, child, progress) =>
                                  progress == null
                                  ? child
                                  : _HeroFallback(name: p.name),
                            )
                          : _HeroFallback(name: p.name),

                      // Gradient overlay — dark at bottom for text readability
                      const DecoratedBox(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                            colors: [Color(0x00000000), Color(0xCC000000)],
                            stops: [0.4, 1.0],
                          ),
                        ),
                      ),

                      // Back button
                      SafeArea(
                        child: Align(
                          alignment: Alignment.topLeft,
                          child: Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 14,
                              vertical: 12,
                            ),
                            child: Container(
                              height: 36,
                              width: 36,
                              decoration: BoxDecoration(
                                color: Colors.white.withAlpha(230),
                                shape: BoxShape.circle,
                              ),
                              child: IconButton(
                                padding: EdgeInsets.zero,
                                icon: const Icon(
                                  Icons.arrow_back_ios_new,
                                  size: 18,
                                  color: Colors.black87,
                                ),
                                onPressed: () => context.pop(),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                Transform.translate(
                  offset: const Offset(0, -12),
                  child: Container(
                    width: double.infinity,
                    decoration: const BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.vertical(
                        top: Radius.circular(28),
                      ),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(16, 18, 16, 28),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // NAME + VERIFIED
                          Row(
                            children: [
                              Expanded(
                                child: Text(
                                  p.name,
                                  style: const TextStyle(
                                    fontSize: 30,
                                    fontWeight: FontWeight.w700,
                                    color: Color(0xFF2A211B),
                                    height: 1.1,
                                  ),
                                ),
                              ),
                              if (p.verified)
                                Container(
                                  height: 24,
                                  width: 24,
                                  decoration: const BoxDecoration(
                                    color: Color(0xFFFF8F3C),
                                    shape: BoxShape.circle,
                                  ),
                                  child: const Icon(
                                    Icons.check,
                                    size: 14,
                                    color: Colors.white,
                                  ),
                                ),
                            ],
                          ),

                          const SizedBox(height: 12),

                          // RATING
                          Row(
                            children: [
                              const Icon(
                                Icons.star,
                                color: Color(0xFFFF9B2F),
                                size: 18,
                              ),
                              const SizedBox(width: 4),
                              Text(
                                '${p.rating}',
                                style: const TextStyle(
                                  fontWeight: FontWeight.w700,
                                  fontSize: 14,
                                  color: Color(0xFF473C33),
                                ),
                              ),
                              const SizedBox(width: 6),
                              const Text(
                                '·',
                                style: TextStyle(color: Color(0xFF8B8179)),
                              ),
                              const SizedBox(width: 6),
                              Expanded(
                                child: Text(
                                  '${p.pujaCount}+ Pujas performed',
                                  style: const TextStyle(
                                    fontSize: 14,
                                    color: Color(0xFF7C7068),
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ),
                            ],
                          ),

                          const SizedBox(height: 20),

                          // SERVICES
                          _ServiceTags(services: p.services),

                          const SizedBox(height: 28),

                          // LANGUAGES TITLE
                          const Row(
                            children: [
                              Icon(
                                Icons.translate,
                                size: 18,
                                color: Color(0xFF725F53),
                              ),
                              SizedBox(width: 8),
                              Text(
                                'LANGUAGES',
                                style: TextStyle(
                                  letterSpacing: 1.2,
                                  fontWeight: FontWeight.w700,
                                  fontSize: 11,
                                  color: Color(0xFF8C7B70),
                                ),
                              ),
                            ],
                          ),

                          const SizedBox(height: 10),

                          Text(
                            p.languages.join(', '),
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                              color: Color(0xFF2D241F),
                            ),
                          ),

                          const SizedBox(height: 30),

                          // ABOUT TITLE
                          const Text(
                            'About Panditji',
                            style: TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.w700,
                              color: Color(0xFF2A211B),
                            ),
                          ),

                          const SizedBox(height: 14),

                          Text(
                            p.bio,
                            maxLines: _expanded ? null : 6,
                            overflow: _expanded ? null : TextOverflow.ellipsis,
                            style: const TextStyle(
                              height: 1.8,
                              fontSize: 15,
                              color: Color(0xFF685D56),
                              fontWeight: FontWeight.w500,
                            ),
                          ),

                          const SizedBox(height: 8),

                          GestureDetector(
                            onTap: () {
                              setState(() {
                                _expanded = !_expanded;
                              });
                            },
                            child: Text(
                              _expanded ? 'Show less' : 'Read more',
                              style: const TextStyle(
                                color: Color(0xFFE28B3D),
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),

                          const SizedBox(height: 28),

                          // NEXT MUHURAT CARD
                          _NextMuhuratCard(
                            day: p.nextMuhurat.day,
                            timeRange: p.nextMuhurat.timeRange,
                            fastFilling: p.nextMuhurat.fastFilling,
                          ),

                          const SizedBox(height: 28),

                          // BOOK BUTTON
                          SizedBox(
                            width: double.infinity,
                            child: AppButton(
                              label: 'Check Availability / Book Now',
                              onPressed: _openBookingModal,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// Fallback when photo is missing or fails to load
class _HeroFallback extends StatelessWidget {
  final String name;
  const _HeroFallback({required this.name});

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
      color: const Color(0xFF7A2F1A),
      child: Center(
        child: Text(
          _initials,
          style: const TextStyle(
            fontSize: 72,
            fontWeight: FontWeight.w700,
            color: Colors.white,
          ),
        ),
      ),
    );
  }
}

class _ServiceTags extends StatefulWidget {
  final List<String> services;

  const _ServiceTags({required this.services});

  @override
  State<_ServiceTags> createState() => _ServiceTagsState();
}

class _ServiceTagsState extends State<_ServiceTags> {
  bool _showAll = false;

  @override
  Widget build(BuildContext context) {
    final visible = _showAll
        ? widget.services
        : widget.services.take(3).toList();

    final remaining = widget.services.length - 3;

    return Wrap(
      spacing: 10,
      runSpacing: 10,
      children: [
        ...visible.map(
          (service) => Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
            decoration: BoxDecoration(
              color: const Color(0xFFFFF1E4),
              borderRadius: BorderRadius.circular(30),
            ),
            child: Text(
              service,
              style: const TextStyle(
                color: Color(0xFF9D5E1D),
                fontWeight: FontWeight.w600,
                fontSize: 13,
              ),
            ),
          ),
        ),

        if (!_showAll && remaining > 0)
          GestureDetector(
            onTap: () {
              setState(() {
                _showAll = true;
              });
            },
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
              decoration: BoxDecoration(
                color: const Color(0xFFEAEAEA),
                borderRadius: BorderRadius.circular(30),
              ),
              child: Text(
                '+$remaining More',
                style: const TextStyle(
                  color: Color(0xFF5C5C5C),
                  fontWeight: FontWeight.w600,
                  fontSize: 13,
                ),
              ),
            ),
          ),
      ],
    );
  }
}

class _NextMuhuratCard extends StatelessWidget {
  final String day;
  final String timeRange;
  final bool fastFilling;

  const _NextMuhuratCard({
    required this.day,
    required this.timeRange,
    required this.fastFilling,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFFEAF0EF),
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        children: [
          Row(
            children: [
              const Icon(
                Icons.calendar_month_outlined,
                size: 20,
                color: Color(0xFFE5893A),
              ),
              const SizedBox(width: 10),
              const Text(
                'Next Available Muhurat',
                style: TextStyle(
                  fontWeight: FontWeight.w700,
                  color: Color(0xFF2C2C2C),
                  fontSize: 15,
                ),
              ),
            ],
          ),

          const SizedBox(height: 14),

          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: const Color(0xFFE7DDD5)),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        day,
                        style: const TextStyle(
                          fontSize: 13,
                          color: Color(0xFF9C9189),
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        timeRange,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w800,
                          color: Color(0xFF1F1F1F),
                        ),
                      ),
                    ],
                  ),
                ),

                if (fastFilling)
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: const Color(0xFFFFE6D3),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const Text(
                      'FAST FILLING',
                      style: TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.w800,
                        color: Color(0xFFE38B43),
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
