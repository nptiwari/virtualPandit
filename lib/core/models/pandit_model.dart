class NextMuhurat {
  final String day;
  final String timeRange;
  final bool fastFilling;

  const NextMuhurat({
    required this.day,
    required this.timeRange,
    required this.fastFilling,
  });

  factory NextMuhurat.fromJson(Map<String, dynamic> json) => NextMuhurat(
        day: json['day'] as String,
        timeRange: json['timeRange'] as String,
        fastFilling: json['fastFilling'] as bool,
      );
}

class PanditModel {
  final String id;
  final String name;
  final bool verified;
  final double rating;
  final int pujaCount;
  final List<String> services;
  final List<String> languages;
  final double distanceKm;
  final bool availableNow;
  final String bio;
  final String photoUrl;
  final NextMuhurat nextMuhurat;
  final Map<String, List<String>> availableSlots;
  final List<String> auspiciousDates;

  const PanditModel({
    required this.id,
    required this.name,
    required this.verified,
    required this.rating,
    required this.pujaCount,
    required this.services,
    required this.languages,
    required this.distanceKm,
    required this.availableNow,
    required this.bio,
    required this.photoUrl,
    required this.nextMuhurat,
    required this.availableSlots,
    required this.auspiciousDates,
  });

  factory PanditModel.fromJson(Map<String, dynamic> json) => PanditModel(
        id: json['id'] as String,
        name: json['name'] as String,
        verified: json['verified'] as bool,
        rating: (json['rating'] as num).toDouble(),
        pujaCount: json['pujaCount'] as int,
        services: List<String>.from(json['services'] as List),
        languages: List<String>.from(json['languages'] as List),
        distanceKm: (json['distanceKm'] as num).toDouble(),
        availableNow: json['availableNow'] as bool,
        bio: json['bio'] as String,
        photoUrl: json['photoUrl'] as String,
        nextMuhurat: NextMuhurat.fromJson(
            json['nextMuhurat'] as Map<String, dynamic>),
        availableSlots: (json['availableSlots'] as Map<String, dynamic>).map(
          (k, v) => MapEntry(k, List<String>.from(v as List)),
        ),
        auspiciousDates: List<String>.from(json['auspiciousDates'] as List),
      );
}
