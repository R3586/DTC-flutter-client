class ResultModel {
  final String id;
  final String tumorType;
  final double confidence;
  final String imageUrl;
  final DateTime createdAt;
  ResultModel({
    required this.id,
    required this.tumorType,
    required this.confidence,
    required this.imageUrl,
    required this.createdAt,
  });

  factory ResultModel.fromJson(Map<String,dynamic> j) {
    return ResultModel(
      id: j['id'],
      tumorType: j['tumor_type'],
      confidence: (j['confidence'] as num).toDouble(),
      imageUrl: j['image_url'],
      createdAt: DateTime.parse(j['created_at']),
    );
  }
}
