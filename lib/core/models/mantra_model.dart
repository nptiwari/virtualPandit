class MantraModel {
  final String id;
  final String categoryId;
  final String title;
  final String category;
  final int durationSeconds;
  final String sanskritText;
  final String englishInterpretation;
  final String audioUrl;

  const MantraModel({
    required this.id,
    required this.categoryId,
    required this.title,
    required this.category,
    required this.durationSeconds,
    required this.sanskritText,
    required this.englishInterpretation,
    required this.audioUrl,
  });

  factory MantraModel.fromJson(Map<String, dynamic> json) => MantraModel(
        id: json['id'] as String,
        categoryId: json['categoryId'] as String? ?? '',
        title: json['title'] as String,
        category: json['category'] as String,
        durationSeconds: json['durationSeconds'] as int,
        sanskritText: json['sanskritText'] as String,
        englishInterpretation: json['englishInterpretation'] as String,
        audioUrl: json['audioUrl'] as String,
      );

  String get formattedDuration {
    final m = durationSeconds ~/ 60;
    final s = durationSeconds % 60;
    return '$m:${s.toString().padLeft(2, '0')}';
  }
}

class MantraCategory {
  final String id;
  final String name;
  final int displayCount;
  final List<MantraModel> mantras;

  const MantraCategory({
    required this.id,
    required this.name,
    required this.displayCount,
    required this.mantras,
  });
}
