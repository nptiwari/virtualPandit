import 'package:flutter/foundation.dart';
import '../../../core/models/booking_model.dart';
import '../../../core/services/mock_data_service.dart';

class BookingProvider extends ChangeNotifier {
  final _service = MockDataService.instance;

  List<BookingModel> get bookings => _service.getBookings();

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
    final booking = await _service.createBooking(
      panditId: panditId,
      panditName: panditName,
      panditPhotoUrl: panditPhotoUrl,
      date: date,
      timeSlot: timeSlot,
      pujaType: pujaType,
      address: address,
      specialInstructions: specialInstructions,
    );
    notifyListeners();
    return booking;
  }
}
