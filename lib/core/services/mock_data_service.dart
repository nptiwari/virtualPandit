import 'dart:convert';
import 'package:flutter/services.dart';
import '../models/pandit_model.dart';
import '../models/mantra_model.dart';
import '../models/booking_model.dart';

class MockDataService {
  MockDataService._();
  static final MockDataService instance = MockDataService._();

  List<PanditModel>? _pandits;
  List<MantraModel>? _mantras;
  final List<BookingModel> _bookings = [];

  Future<List<PanditModel>> getPandits() async {
    if (_pandits != null) return _pandits!;
    final raw = await rootBundle.loadString('assets/data/pandits.json');
    final list = json.decode(raw) as List;
    _pandits = list
        .map((e) => PanditModel.fromJson(e as Map<String, dynamic>))
        .toList();
    return _pandits!;
  }

  Future<PanditModel?> getPanditById(String id) async {
    final pandits = await getPandits();
    try {
      return pandits.firstWhere((p) => p.id == id);
    } catch (_) {
      return null;
    }
  }

  Future<List<PanditModel>> getPanditsByCategory(String category) async {
    final pandits = await getPandits();
    if (category == 'All') return pandits;
    return pandits
        .where((p) => p.services.any(
              (s) => s.toLowerCase().contains(category.toLowerCase()),
            ))
        .toList();
  }

  Future<List<PanditModel>> searchPandits(String query) async {
    final pandits = await getPandits();
    if (query.isEmpty) return pandits;
    final q = query.toLowerCase();
    return pandits
        .where((p) => p.name.toLowerCase().contains(q))
        .toList();
  }

  Future<List<MantraModel>> getMantras() async {
    if (_mantras != null) return _mantras!;
    final raw = await rootBundle.loadString('assets/data/mantras.json');
    final list = json.decode(raw) as List;
    _mantras = list
        .map((e) => MantraModel.fromJson(e as Map<String, dynamic>))
        .toList();
    return _mantras!;
  }

  Future<MantraModel?> getMantraById(String id) async {
    final mantras = await getMantras();
    try {
      return mantras.firstWhere((m) => m.id == id);
    } catch (_) {
      return null;
    }
  }

  Future<List<MantraModel>> searchMantras(String query) async {
    final mantras = await getMantras();
    if (query.isEmpty) return mantras;
    final q = query.toLowerCase();
    return mantras
        .where((m) =>
            m.title.toLowerCase().contains(q) ||
            m.category.toLowerCase().contains(q))
        .toList();
  }

  List<BookingModel> getBookings() => List.unmodifiable(_bookings);

  Future<BookingModel> createBooking({
    required String panditId,
    required String panditName,
    required String panditPhotoUrl,
    required String date,
    required String timeSlot,
    required String pujaType,
    required String address,
    required String specialInstructions,
  }) async {
    // Simulate network delay
    await Future.delayed(const Duration(milliseconds: 800));

    final booking = BookingModel(
      id: 'b${DateTime.now().millisecondsSinceEpoch}',
      panditId: panditId,
      panditName: panditName,
      panditPhotoUrl: panditPhotoUrl,
      date: date,
      timeSlot: timeSlot,
      pujaType: pujaType,
      address: address,
      specialInstructions: specialInstructions,
      status: BookingStatus.pending,
    );

    _bookings.insert(0, booking);
    return booking;
  }
}
