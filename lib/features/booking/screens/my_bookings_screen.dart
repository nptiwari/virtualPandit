import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../../core/models/booking_model.dart';
import '../providers/booking_provider.dart';

class MyBookingsScreen extends StatelessWidget {
  const MyBookingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF2F5F5),
      body: SafeArea(
        child: Column(
          children: [
            // ── Header ───────
            Container(
              color: Colors.white,
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              child: Row(
                children: [
                  GestureDetector(
                    onTap: () => context.pop(),
                    child: Container(
                      width: 36,
                      height: 36,
                      decoration: BoxDecoration(
                        color: const Color(0xFFF3F4F5),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.arrow_back_ios_new,
                        size: 16,
                        color: Color(0xFF333333),
                      ),
                    ),
                  ),
                  const Expanded(
                    child: Text(
                      'My Bookings',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: Color(0xFFE67E22),
                        fontWeight: FontWeight.w700,
                        fontSize: 18,
                      ),
                    ),
                  ),
                  const SizedBox(width: 36),
                ],
              ),
            ),

            // ── List ────
            Expanded(
              child: Consumer<BookingProvider>(
                builder: (context, provider, _) {
                  final bookings = provider.bookings;

                  if (bookings.isEmpty) {
                    return _EmptyState();
                  }

                  return ListView.builder(
                    padding: const EdgeInsets.all(16),
                    itemCount: bookings.length,
                    itemBuilder: (context, index) => Padding(
                      padding: const EdgeInsets.only(bottom: 14),
                      child: _BookingCard(booking: bookings[index]),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ── Empty state ───────────────────────────────────────────────────────────────
class _EmptyState extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 88,
              height: 88,
              decoration: BoxDecoration(
                color: const Color(0xFFFFF1E4),
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.event_note_outlined,
                size: 40,
                color: Color(0xFFE67E22),
              ),
            ),
            const SizedBox(height: 20),
            const Text(
              'No bookings yet',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w700,
                color: Color(0xFF1A1A1A),
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'Find a Pandit and book your\nfirst puja ceremony',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 14,
                color: Color(0xFF888888),
                height: 1.5,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ── Booking card ──────────────────────────────────────────────────────────────
class _BookingCard extends StatelessWidget {
  final BookingModel booking;
  const _BookingCard({required this.booking});

  static String _formatDate(String v) {
    if (!v.contains('-')) return v;
    final p = v.split('-');
    if (p.length != 3) return v;
    const months = [
      '',
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'May',
      'Jun',
      'Jul',
      'Aug',
      'Sep',
      'Oct',
      'Nov',
      'Dec',
    ];
    final mo = int.tryParse(p[1]) ?? 0;
    return '${months[mo]} ${p[2]}, ${p[0]}';
  }

  static String _formatTime(String v) {
    if (!v.contains(':') || v.contains('AM') || v.contains('PM')) return v;
    final p = v.split(':');
    final h = int.parse(p[0]);
    final suffix = h >= 12 ? 'PM' : 'AM';
    final fh = h == 0
        ? 12
        : h > 12
        ? h - 12
        : h;
    return '${fh.toString().padLeft(2, '0')}:${p[1]} $suffix';
  }

  @override
  Widget build(BuildContext context) {
    final (statusLabel, statusColor, statusBg) = switch (booking.status) {
      BookingStatus.confirmed => (
        'Confirmed',
        const Color(0xFF27AE60),
        const Color(0xFFD4EFDF),
      ),
      BookingStatus.declined => (
        'Declined',
        const Color(0xFF888888),
        const Color(0xFFEEEEEE),
      ),
      BookingStatus.pending => (
        'Pending',
        const Color(0xFFE67E22),
        const Color(0xFFFFF1E4),
      ),
    };

    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withAlpha(10),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // ── Top: photo + name + status ───────────────────────────
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 12),
            child: Row(
              children: [
                // Pandit photo
                _PanditPhoto(
                  photoUrl: booking.panditPhotoUrl,
                  name: booking.panditName,
                ),
                const SizedBox(width: 12),
                // Name + puja type
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        booking.panditName,
                        style: const TextStyle(
                          fontWeight: FontWeight.w700,
                          fontSize: 16,
                          color: Color(0xFF1A1A1A),
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 2),
                      Text(
                        booking.pujaType,
                        style: const TextStyle(
                          fontSize: 13,
                          color: Color(0xFF888888),
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 8),
                // Status badge
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: statusBg,
                    borderRadius: BorderRadius.circular(999),
                  ),
                  child: Text(
                    statusLabel,
                    style: TextStyle(
                      color: statusColor,
                      fontWeight: FontWeight.w700,
                      fontSize: 12,
                    ),
                  ),
                ),
              ],
            ),
          ),

          // ── Divider ──────────
          Container(height: 1, color: const Color(0xFFF0F0F0)),

          // ── Footer: date + time ────────
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            child: Row(
              children: [
                const Icon(
                  Icons.calendar_today_outlined,
                  size: 14,
                  color: Color(0xFF888888),
                ),
                const SizedBox(width: 6),
                Text(
                  _formatDate(booking.date),
                  style: const TextStyle(
                    fontSize: 13,
                    color: Color(0xFF555555),
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(width: 16),
                const Icon(
                  Icons.access_time,
                  size: 14,
                  color: Color(0xFF888888),
                ),
                const SizedBox(width: 6),
                Text(
                  _formatTime(booking.timeSlot),
                  style: const TextStyle(
                    fontSize: 13,
                    color: Color(0xFF555555),
                    fontWeight: FontWeight.w500,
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

// ── Pandit photo with initials fallback ─────────────
class _PanditPhoto extends StatelessWidget {
  final String photoUrl;
  final String name;
  const _PanditPhoto({required this.photoUrl, required this.name});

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
      width: 48,
      height: 48,
      decoration: const BoxDecoration(
        shape: BoxShape.circle,
        color: Color(0xFFFFDCC5),
      ),
      clipBehavior: Clip.antiAlias,
      child: photoUrl.isNotEmpty
          ? Image.network(
              photoUrl,
              fit: BoxFit.cover,
              errorBuilder: (ctx, e, s) => _Initial(initials: _initials),
              loadingBuilder: (ctx, child, p) =>
                  p == null ? child : _Initial(initials: _initials),
            )
          : _Initial(initials: _initials),
    );
  }
}

class _Initial extends StatelessWidget {
  final String initials;
  const _Initial({required this.initials});

  @override
  Widget build(BuildContext context) => Center(
    child: Text(
      initials,
      style: const TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.w700,
        color: Color(0xFF9D5E1D),
      ),
    ),
  );
}
