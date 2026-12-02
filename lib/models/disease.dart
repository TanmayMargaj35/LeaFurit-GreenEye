class Disease {
  final String name;
  final String scientificName;
  final String severity;
  final String description;
  final List<String> symptoms;
  final List<String> treatments;
  final DateTime detectedAt;
  final double confidence;

  Disease({
    required this.name,
    required this.scientificName,
    required this.severity,
    required this.description,
    required this.symptoms,
    required this.treatments,
    required this.detectedAt,
    this.confidence = 0.0,
  });

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'scientificName': scientificName,
      'severity': severity,
      'description': description,
      'symptoms': symptoms,
      'treatments': treatments,
      'detectedAt': detectedAt.toIso8601String(),
      'confidence': confidence,
    };
  }

  factory Disease.fromJson(Map<String, dynamic> json) {
    return Disease(
      name: json['name'],
      scientificName: json['scientificName'],
      severity: json['severity'],
      description: json['description'],
      symptoms: List<String>.from(json['symptoms']),
      treatments: List<String>.from(json['treatments']),
      detectedAt: DateTime.parse(json['detectedAt']),
      confidence: json['confidence'] ?? 0.0,
    );
  }
}
