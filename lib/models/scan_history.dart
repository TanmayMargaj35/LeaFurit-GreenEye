class ScanHistory {
  final String id;
  final String diseaseName;
  final String severity;
  final double confidence;
  final DateTime scannedAt;
  final String? imagePath;

  ScanHistory({
    required this.id,
    required this.diseaseName,
    required this.severity,
    required this.confidence,
    required this.scannedAt,
    this.imagePath,
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'diseaseName': diseaseName,
      'severity': severity,
      'confidence': confidence,
      'scannedAt': scannedAt.toIso8601String(),
      'imagePath': imagePath,
    };
  }

  factory ScanHistory.fromJson(Map<String, dynamic> json) {
    return ScanHistory(
      id: json['id'],
      diseaseName: json['diseaseName'],
      severity: json['severity'],
      confidence: json['confidence'],
      scannedAt: DateTime.parse(json['scannedAt']),
      imagePath: json['imagePath'],
    );
  }
}
