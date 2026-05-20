import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../../../core/models/pandit_model.dart';
import '../../../navigation/app_router.dart';
import '../providers/booking_provider.dart';

class BookingModal extends StatefulWidget {
  final PanditModel pandit;

  const BookingModal({super.key, required this.pandit});

  @override
  State<BookingModal> createState() => _BookingModalState();
}

class _BookingModalState extends State<BookingModal> {
  DateTime? _selectedDate;
  String? _selectedSlot;

  bool _isLoading = false;
  bool _confirmed = false;

  DateTime get _today => DateTime.now();

  List<String> get _slotsForDate {
    if (_selectedDate == null) return [];

    final key =
        '${_selectedDate!.year}-${_selectedDate!.month.toString().padLeft(2, '0')}-${_selectedDate!.day.toString().padLeft(2, '0')}';

    return widget.pandit.availableSlots[key] ?? [];
  }

  bool _isAuspicious(DateTime date) {
    final key =
        '${date.year}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}';

    return widget.pandit.auspiciousDates.contains(key);
  }

  Future<void> _submit() async {
    if (_selectedDate == null || _selectedSlot == null) return;

    setState(() => _isLoading = true);

    final dateStr =
        '${_selectedDate!.year}-${_selectedDate!.month.toString().padLeft(2, '0')}-${_selectedDate!.day.toString().padLeft(2, '0')}';

    final booking = await context.read<BookingProvider>().createBooking(
      panditId: widget.pandit.id,
      panditName: widget.pandit.name,
      panditPhotoUrl: widget.pandit.photoUrl,
      date: dateStr,
      timeSlot: _selectedSlot!,
      pujaType: widget.pandit.services.first,
      address: '',
      specialInstructions: '',
    );

    if (!mounted) return;

    setState(() {
      _isLoading = false;
      _confirmed = true;
    });

    await Future.delayed(const Duration(seconds: 1));

    if (!mounted) return;

    Navigator.pop(context);

    context.push(
      AppRoutes.bookingConfirmation,
      extra: {
        'panditName': booking.panditName,
        'panditPhotoUrl': booking.panditPhotoUrl,
        'date': booking.date,
        'timeSlot': booking.timeSlot,
        'pujaType': booking.pujaType,
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return DraggableScrollableSheet(
      initialChildSize: 0.82,
      minChildSize: 0.55,
      maxChildSize: 0.92,
      builder: (context, scrollController) {
        return Container(
          decoration: const BoxDecoration(
            color: Color(0xFFF8F8F8),
            borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
          ),
          child: Column(
            children: [
              // HANDLE
              Padding(
                padding: const EdgeInsets.only(top: 10),
                child: Container(
                  height: 5,
                  width: 42,
                  decoration: BoxDecoration(
                    color: const Color(0xFFD8CDC5),
                    borderRadius: BorderRadius.circular(20),
                  ),
                ),
              ),

              const SizedBox(height: 18),

              // HEADER
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Row(
                  children: [
                    const Text(
                      'Book Priest',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                        color: Color(0xFF1F1F1F),
                      ),
                    ),
                    const Spacer(),
                    GestureDetector(
                      onTap: () => Navigator.pop(context),
                      child: const Icon(
                        Icons.close,
                        size: 22,
                        color: Color(0xFF6A4A35),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 16),

              Container(height: 1, color: const Color(0xFFE4DED8)),

              Expanded(
                child: SingleChildScrollView(
                  controller: scrollController,
                  padding: const EdgeInsets.fromLTRB(16, 14, 16, 24),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // DATE SECTION
                      const Text(
                        'Select Date',
                        style: TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.w700,
                          color: Color(0xFF1F1F1F),
                        ),
                      ),

                      const SizedBox(height: 4),

                      const Text(
                        'Auspicious times marked in saffron',
                        style: TextStyle(
                          fontSize: 13,
                          color: Color(0xFF8D6E5A),
                          fontWeight: FontWeight.w500,
                        ),
                      ),

                      const SizedBox(height: 16),

                      _CalendarPicker(
                        selectedDate: _selectedDate,
                        today: _today,
                        isAuspicious: _isAuspicious,
                        onDateSelected: (d) {
                          setState(() {
                            _selectedDate = d;
                            _selectedSlot = null;
                          });
                        },
                      ),

                      const SizedBox(height: 28),

                      // TIME SECTION
                      const Text(
                        'Select Time',
                        style: TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.w700,
                          color: Color(0xFF1F1F1F),
                        ),
                      ),

                      const SizedBox(height: 16),

                      SizedBox(
                        height: 48,
                        child: _selectedDate == null
                            ? const Center(child: Text('Select a date first'))
                            : ListView.separated(
                                scrollDirection: Axis.horizontal,
                                itemCount: _slotsForDate.length,
                                separatorBuilder: (ctx, idx) =>
                                    const SizedBox(width: 12),
                                itemBuilder: (context, index) {
                                  final slot = _slotsForDate[index];

                                  return _TimeSlotChip(
                                    slot: slot,
                                    isSelected: _selectedSlot == slot,
                                    onTap: () {
                                      setState(() {
                                        _selectedSlot = slot;
                                      });
                                    },
                                  );
                                },
                              ),
                      ),

                      const SizedBox(height: 36),

                      // BUTTON
                      _confirmed
                          ? Container(
                              width: double.infinity,
                              padding: const EdgeInsets.all(14),
                              decoration: BoxDecoration(
                                color: const Color(0xFFDFF5E3),
                                borderRadius: BorderRadius.circular(14),
                              ),
                              child: const Row(
                                children: [
                                  Icon(Icons.check_circle, color: Colors.green),
                                  SizedBox(width: 10),
                                  Expanded(
                                    child: Text(
                                      'Booking Confirmed',
                                      style: TextStyle(
                                        fontWeight: FontWeight.w700,
                                        color: Colors.green,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            )
                          : SizedBox(
                              width: double.infinity,
                              height: 54,
                              child: ElevatedButton(
                                onPressed:
                                    (_selectedDate != null &&
                                        _selectedSlot != null &&
                                        !_isLoading)
                                    ? _submit
                                    : null,
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: const Color(0xFFE67E22),
                                  disabledBackgroundColor: const Color(
                                    0xFFE67E22,
                                  ),
                                  elevation: 0,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                ),
                                child: _isLoading
                                    ? const SizedBox(
                                        height: 20,
                                        width: 20,
                                        child: CircularProgressIndicator(
                                          strokeWidth: 2,
                                          color: Colors.white,
                                        ),
                                      )
                                    : const Text(
                                        'Confirm Booking Request',
                                        style: TextStyle(
                                          fontWeight: FontWeight.w700,
                                          fontSize: 14,
                                          color: Colors.white,
                                        ),
                                      ),
                              ),
                            ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _CalendarPicker extends StatefulWidget {
  final DateTime? selectedDate;
  final DateTime today;
  final bool Function(DateTime) isAuspicious;
  final ValueChanged<DateTime> onDateSelected;

  const _CalendarPicker({
    required this.selectedDate,
    required this.today,
    required this.isAuspicious,
    required this.onDateSelected,
  });

  @override
  State<_CalendarPicker> createState() => _CalendarPickerState();
}

class _CalendarPickerState extends State<_CalendarPicker> {
  late DateTime _month;

  @override
  void initState() {
    super.initState();

    _month = DateTime(widget.today.year, widget.today.month);
  }

  @override
  Widget build(BuildContext context) {
    final daysInMonth = DateUtils.getDaysInMonth(_month.year, _month.month);

    final firstWeekday = DateTime(_month.year, _month.month, 1).weekday % 7;

    final monthNames = [
      'January',
      'February',
      'March',
      'April',
      'May',
      'June',
      'July',
      'August',
      'September',
      'October',
      'November',
      'December',
    ];

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFFF1F4F4),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: const Color(0xFFE2CFC1)),
      ),
      child: Column(
        children: [
          // MONTH HEADER
          Row(
            children: [
              Text(
                '${monthNames[_month.month - 1]} ${_month.year}',
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFF1F1F1F),
                ),
              ),

              const Spacer(),

              GestureDetector(
                onTap: () {
                  setState(() {
                    _month = DateTime(_month.year, _month.month - 1);
                  });
                },
                child: const Icon(Icons.chevron_left, color: Color(0xFF466173)),
              ),

              const SizedBox(width: 10),

              GestureDetector(
                onTap: () {
                  setState(() {
                    _month = DateTime(_month.year, _month.month + 1);
                  });
                },
                child: const Icon(
                  Icons.chevron_right,
                  color: Color(0xFF1F3D4D),
                ),
              ),
            ],
          ),

          const SizedBox(height: 22),

          // DAYS HEADER
          Row(
            children: ['S', 'M', 'T', 'W', 'T', 'F', 'S']
                .map(
                  (e) => Expanded(
                    child: Center(
                      child: Text(
                        e,
                        style: const TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w600,
                          color: Color(0xFF6D8290),
                        ),
                      ),
                    ),
                  ),
                )
                .toList(),
          ),

          const SizedBox(height: 14),

          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: firstWeekday + daysInMonth,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 7,
              mainAxisSpacing: 10,
              crossAxisSpacing: 4,
              childAspectRatio: 1,
            ),
            itemBuilder: (context, index) {
              if (index < firstWeekday) {
                return const SizedBox();
              }

              final day = index - firstWeekday + 1;

              final date = DateTime(_month.year, _month.month, day);

              final isSelected =
                  widget.selectedDate != null &&
                  DateUtils.isSameDay(widget.selectedDate, date);

              final isAuspicious = widget.isAuspicious(date);

              final isPast = date.isBefore(
                DateTime(
                  widget.today.year,
                  widget.today.month,
                  widget.today.day,
                ),
              );

              return GestureDetector(
                onTap: isPast ? null : () => widget.onDateSelected(date),
                child: Column(
                  children: [
                    Container(
                      height: 32,
                      width: 32,
                      decoration: BoxDecoration(
                        color: isSelected
                            ? const Color(0xFFE58A27)
                            : Colors.transparent,
                        shape: BoxShape.circle,
                      ),
                      alignment: Alignment.center,
                      child: Text(
                        '$day',
                        style: TextStyle(
                          color: isPast ? Colors.grey : const Color(0xFF183042),
                          fontWeight: isSelected
                              ? FontWeight.w700
                              : FontWeight.w500,
                          fontSize: 15,
                        ),
                      ),
                    ),

                    if (isAuspicious && !isSelected)
                      Container(
                        margin: const EdgeInsets.only(top: 2),
                        height: 4,
                        width: 4,
                        decoration: const BoxDecoration(
                          color: Color(0xFFE58A27),
                          shape: BoxShape.circle,
                        ),
                      ),
                  ],
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}

class _TimeSlotChip extends StatelessWidget {
  final String slot;
  final bool isSelected;
  final VoidCallback onTap;

  const _TimeSlotChip({
    required this.slot,
    required this.isSelected,
    required this.onTap,
  });

  String _format(String slot) {
    final parts = slot.split(':');

    final h = int.parse(parts[0]);

    final m = parts[1];

    final period = h < 12 ? 'AM' : 'PM';

    final hour = h == 0
        ? 12
        : h > 12
        ? h - 12
        : h;

    return '${hour.toString().padLeft(2, '0')}:$m $period';
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        decoration: BoxDecoration(
          color: isSelected ? const Color(0xFFFFE8D8) : const Color(0xFFEFF4F4),
          borderRadius: BorderRadius.circular(28),
          border: Border.all(
            color: isSelected
                ? const Color(0xFFE58A27)
                : const Color(0xFFD2DEDE),
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (isSelected)
              const Padding(
                padding: EdgeInsets.only(right: 6),
                child: Icon(
                  Icons.access_time,
                  size: 14,
                  color: Color(0xFF9B5A1A),
                ),
              ),

            Text(
              _format(slot),
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w700,
                color: isSelected
                    ? const Color(0xFF9B5A1A)
                    : const Color(0xFF203A4A),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
