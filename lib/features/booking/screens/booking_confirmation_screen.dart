import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../navigation/app_router.dart';

class BookingConfirmationScreen extends StatelessWidget {
  final Map<String, dynamic> bookingData;

  const BookingConfirmationScreen({super.key, required this.bookingData});

  @override
  Widget build(BuildContext context) {
    final panditName = bookingData['panditName'] as String? ?? 'Pandit Sharma';
    final panditPhotoUrl = bookingData['panditPhotoUrl'] as String? ?? '';
    final date = bookingData['date'] as String? ?? '';
    final timeSlot = bookingData['timeSlot'] as String? ?? '';
    final pujaType = bookingData['pujaType'] as String? ?? '';

    return Scaffold(
      backgroundColor: const Color(0xFFEAF1F1),
      body: SafeArea(
        child: Column(
          children: [
            // ── Scrollable content ──────────────────────────────────
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(16, 26, 16, 16),
                child: Column(
                  children: [
                    // SUCCESS ICON
                    Container(
                      height: 112,
                      width: 112,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withAlpha(15),
                            blurRadius: 22,
                            offset: const Offset(0, 8),
                          ),
                        ],
                      ),
                      child: Center(
                        child: Container(
                          height: 46,
                          width: 46,
                          decoration: const BoxDecoration(
                            color: Color(0xFFE67E22),
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(
                            Icons.check,
                            color: Colors.white,
                            size: 30,
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 24),

                    // TITLE
                    const Text(
                      'Booking Confirmed!',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.w800,
                        color: Color(0xFF111111),
                      ),
                    ),

                    const SizedBox(height: 10),

                    // SUBTITLE
                    const Padding(
                      padding: EdgeInsets.symmetric(horizontal: 12),
                      child: Text(
                        'Your puja request has been sent to Pandit ji. You will receive a notification once they accept.',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          height: 1.5,
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                          color: Color(0xFF6D625B),
                        ),
                      ),
                    ),

                    const SizedBox(height: 28),

                    // BOOKING DETAIL CARD
                    Container(
                      width: double.infinity,
                      decoration: BoxDecoration(
                        color: const Color(0xFFF7F4F2),
                        borderRadius: BorderRadius.circular(20),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withAlpha(10),
                            blurRadius: 12,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: Column(
                        children: [
                          // PRIEST ROW
                          Padding(
                            padding: const EdgeInsets.fromLTRB(16, 16, 16, 14),
                            child: Row(
                              children: [
                                // Network photo with initials fallback
                                _PanditAvatar(
                                  photoUrl: panditPhotoUrl,
                                  name: panditName,
                                ),
                                const SizedBox(width: 12),
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    const Text(
                                      'PRIEST',
                                      style: TextStyle(
                                        fontSize: 10,
                                        fontWeight: FontWeight.w700,
                                        letterSpacing: 1.2,
                                        color: Color(0xFF8B817B),
                                      ),
                                    ),
                                    const SizedBox(height: 2),
                                    Text(
                                      panditName,
                                      style: const TextStyle(
                                        fontSize: 18,
                                        fontWeight: FontWeight.w700,
                                        color: Color(0xFF222222),
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),

                          Container(height: 1, color: const Color(0xFFE7DFD9)),

                          // DATE + TIME
                          Padding(
                            padding: const EdgeInsets.fromLTRB(16, 14, 16, 14),
                            child: Row(
                              children: [
                                Expanded(
                                  child: _InfoItem(
                                    icon: Icons.calendar_today,
                                    label: 'Date',
                                    value: _formatDate(date),
                                  ),
                                ),
                                Container(
                                  width: 1,
                                  height: 40,
                                  color: const Color(0xFFE7DFD9),
                                ),
                                Expanded(
                                  child: Padding(
                                    padding: const EdgeInsets.only(left: 16),
                                    child: _InfoItem(
                                      icon: Icons.access_time,
                                      label: 'Time',
                                      value: _formatTime(timeSlot),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),

                          Container(height: 1, color: const Color(0xFFE7DFD9)),

                          // PUJA TYPE
                          Padding(
                            padding: const EdgeInsets.fromLTRB(16, 14, 16, 16),
                            child: _InfoItem(
                              icon: Icons.self_improvement,
                              label: 'Puja Type',
                              value: pujaType,
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 28),

                    // ── Buttons inside scroll — flow with content ──
                    SizedBox(
                      width: double.infinity,
                      height: 54,
                      child: ElevatedButton(
                        onPressed: () => context.go(AppRoutes.pandits),
                        style: ElevatedButton.styleFrom(
                          elevation: 0,
                          backgroundColor: const Color(0xFFE67E22),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14),
                          ),
                        ),
                        child: const Text(
                          'Back to Home',
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.w700,
                            fontSize: 15,
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 12),

                    SizedBox(
                      width: double.infinity,
                      height: 54,
                      child: OutlinedButton(
                        onPressed: () => context.push(AppRoutes.myBookings),
                        style: OutlinedButton.styleFrom(
                          side: const BorderSide(
                            color: Color(0xFFE67E22),
                            width: 1.5,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14),
                          ),
                        ),
                        child: const Text(
                          'View My Bookings',
                          style: TextStyle(
                            color: Color(0xFFE67E22),
                            fontWeight: FontWeight.w700,
                            fontSize: 15,
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 24),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  static String _formatDate(String value) {
    if (value.contains('-')) {
      final parts = value.split('-');
      if (parts.length == 3) {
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
        final month = int.tryParse(parts[1]) ?? 0;
        return '${months[month]} ${parts[2]}, ${parts[0]}';
      }
    }
    return value;
  }

  static String _formatTime(String value) {
    if (value.contains(':') && !value.contains('AM') && !value.contains('PM')) {
      final parts = value.split(':');
      final hour = int.parse(parts[0]);
      final minute = parts[1];
      final suffix = hour >= 12 ? 'PM' : 'AM';
      final h = hour == 0
          ? 12
          : hour > 12
          ? hour - 12
          : hour;
      return '${h.toString().padLeft(2, '0')}:$minute $suffix';
    }
    return value;
  }
}

// ── Pandit photo: network image with initials fallback ─────
class _PanditAvatar extends StatelessWidget {
  final String photoUrl;
  final String name;

  const _PanditAvatar({required this.photoUrl, required this.name});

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
      width: 52,
      height: 52,
      decoration: const BoxDecoration(
        shape: BoxShape.circle,
        color: Color(0xFFFFDCC5),
      ),
      clipBehavior: Clip.antiAlias,
      child: photoUrl.isNotEmpty
          ? Image.network(
              photoUrl,
              fit: BoxFit.cover,
              errorBuilder: (ctx, err, stack) => _Initials(initials: _initials),
              loadingBuilder: (ctx, child, progress) =>
                  progress == null ? child : _Initials(initials: _initials),
            )
          : _Initials(initials: _initials),
    );
  }
}

class _Initials extends StatelessWidget {
  final String initials;
  const _Initials({required this.initials});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Text(
        initials,
        style: const TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.w700,
          color: Color(0xFF9D5E1D),
        ),
      ),
    );
  }
}

// ── Info item row────
class _InfoItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;

  const _InfoItem({
    required this.icon,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(top: 2),
          child: Icon(icon, size: 14, color: const Color(0xFF6A5144)),
        ),
        const SizedBox(width: 6),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              label,
              style: const TextStyle(
                fontSize: 11,
                color: Color(0xFF8A7C73),
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 2),
            Text(
              value,
              style: const TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w700,
                color: Color(0xFF181818),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
