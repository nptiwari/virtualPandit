enum BookingStatus { pending, confirmed, declined }

class BookingModel {
  final String id;
  final String panditId;
  final String panditName;
  final String panditPhotoUrl;
  final String date;
  final String timeSlot;
  final String pujaType;
  final String address;
  final String specialInstructions;
  final BookingStatus status;

  const BookingModel({
    required this.id,
    required this.panditId,
    required this.panditName,
    required this.panditPhotoUrl,
    required this.date,
    required this.timeSlot,
    required this.pujaType,
    required this.address,
    required this.specialInstructions,
    required this.status,
  });

  factory BookingModel.fromJson(Map<String, dynamic> json) => BookingModel(
        id: json['id'] as String,
        panditId: json['panditId'] as String,
        panditName: json['panditName'] as String,
        panditPhotoUrl: json['panditPhotoUrl'] as String? ?? '',
        date: json['date'] as String,
        timeSlot: json['timeSlot'] as String,
        pujaType: json['pujaType'] as String,
        address: json['address'] as String? ?? '',
        specialInstructions: json['specialInstructions'] as String? ?? '',
        status: BookingStatus.values.firstWhere(
          (e) => e.name == json['status'],
          orElse: () => BookingStatus.pending,
        ),
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'panditId': panditId,
        'panditName': panditName,
        'panditPhotoUrl': panditPhotoUrl,
        'date': date,
        'timeSlot': timeSlot,
        'pujaType': pujaType,
        'address': address,
        'specialInstructions': specialInstructions,
        'status': status.name,
      };
}
