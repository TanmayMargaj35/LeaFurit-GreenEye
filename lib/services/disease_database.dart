import '../models/disease.dart';

class DiseaseDatabase {
  static final DiseaseDatabase _instance = DiseaseDatabase._internal();
  factory DiseaseDatabase() => _instance;
  DiseaseDatabase._internal();

  final Map<String, Map<String, dynamic>> _diseaseInfo = {
    'healthy': {
      'scientificName': 'No disease detected',
      'severity': 'Healthy',
      'description': 'Your plant appears to be healthy with no signs of disease.',
      'symptoms': ['Vibrant green leaves', 'Normal growth', 'No discoloration'],
      'treatments': ['Continue regular care', 'Maintain proper watering', 'Ensure adequate sunlight'],
    },
    'bacterial_spot': {
      'scientificName': 'Xanthomonas spp.',
      'severity': 'Moderate',
      'description': 'Bacterial spot is a common disease affecting leaves and fruits.',
      'symptoms': ['Dark spots with yellow halos', 'Leaf drop', 'Fruit lesions'],
      'treatments': ['Remove infected leaves', 'Apply copper-based bactericide', 'Improve air circulation', 'Avoid overhead watering'],
    },
    'early_blight': {
      'scientificName': 'Alternaria solani',
      'severity': 'Moderate',
      'description': 'Fungal disease causing dark spots with concentric rings on leaves.',
      'symptoms': ['Brown spots with target-like rings', 'Yellowing leaves', 'Premature leaf drop'],
      'treatments': ['Remove affected leaves', 'Apply fungicide (chlorothalonil)', 'Crop rotation', 'Mulch to prevent soil splash'],
    },
    'late_blight': {
      'scientificName': 'Phytophthora infestans',
      'severity': 'Severe',
      'description': 'Devastating fungal disease that can destroy entire crops rapidly.',
      'symptoms': ['Water-soaked lesions', 'White mold on leaf undersides', 'Rapid plant collapse'],
      'treatments': ['Remove infected plants immediately', 'Apply fungicide preventatively', 'Ensure good drainage', 'Avoid wet foliage'],
    },
    'leaf_mold': {
      'scientificName': 'Passalora fulva',
      'severity': 'Mild',
      'description': 'Fungal disease primarily affecting greenhouse-grown plants.',
      'symptoms': ['Yellow spots on upper leaves', 'Olive-green mold underneath', 'Leaf curling'],
      'treatments': ['Reduce humidity', 'Improve ventilation', 'Apply fungicide', 'Remove infected leaves'],
    },
    'septoria_leaf_spot': {
      'scientificName': 'Septoria lycopersici',
      'severity': 'Moderate',
      'description': 'Fungal disease causing circular spots with gray centers.',
      'symptoms': ['Small circular spots', 'Gray centers with dark borders', 'Lower leaves affected first'],
      'treatments': ['Remove infected leaves', 'Apply fungicide', 'Mulch around plants', 'Water at base only'],
    },
    'spider_mites': {
      'scientificName': 'Tetranychus urticae',
      'severity': 'Moderate',
      'description': 'Tiny pests that feed on plant sap causing stippling damage.',
      'symptoms': ['Yellow stippling on leaves', 'Fine webbing', 'Bronzed appearance', 'Leaf drop'],
      'treatments': ['Spray with water', 'Apply neem oil', 'Use insecticidal soap', 'Introduce predatory mites'],
    },
    'target_spot': {
      'scientificName': 'Corynespora cassiicola',
      'severity': 'Moderate',
      'description': 'Fungal disease causing target-like lesions on leaves.',
      'symptoms': ['Brown spots with concentric rings', 'Yellow halos', 'Defoliation'],
      'treatments': ['Apply fungicide', 'Remove infected material', 'Improve air flow', 'Crop rotation'],
    },
    'mosaic_virus': {
      'scientificName': 'Tobacco mosaic virus',
      'severity': 'Severe',
      'description': 'Viral disease causing mottled patterns on leaves.',
      'symptoms': ['Mottled light and dark green patterns', 'Stunted growth', 'Distorted leaves'],
      'treatments': ['Remove infected plants', 'Disinfect tools', 'Control aphids', 'Use resistant varieties'],
    },
    'yellow_leaf_curl': {
      'scientificName': 'Tomato yellow leaf curl virus',
      'severity': 'Severe',
      'description': 'Viral disease transmitted by whiteflies causing severe yield loss.',
      'symptoms': ['Upward leaf curling', 'Yellowing', 'Stunted growth', 'Reduced fruit production'],
      'treatments': ['Remove infected plants', 'Control whiteflies', 'Use reflective mulch', 'Plant resistant varieties'],
    },
    'powdery_mildew': {
      'scientificName': 'Erysiphe cichoracearum',
      'severity': 'Mild',
      'description': 'Fungal infection creating white powdery coating on leaves.',
      'symptoms': ['White powder on leaves', 'Stunted growth', 'Leaf curling', 'Reduced yield'],
      'treatments': ['Neem oil spray', 'Baking soda solution', 'Increase sunlight', 'Prune affected areas'],
    },
    'bacterial_wilt': {
      'scientificName': 'Ralstonia solanacearum',
      'severity': 'Severe',
      'description': 'Bacterial infection causing rapid plant wilting and death.',
      'symptoms': ['Sudden wilting', 'Brown vascular tissue', 'No recovery at night', 'Plant death'],
      'treatments': ['Remove infected plants', 'Soil solarization', 'Crop rotation', 'Use resistant varieties'],
    },
  };

  Disease getDiseaseByLabel(String label, {double confidence = 0.0}) {
    final normalizedLabel = label.toLowerCase().replaceAll(' ', '_').replaceAll('-', '_');
    
    final info = _diseaseInfo[normalizedLabel] ?? {
      'scientificName': 'Unknown',
      'severity': 'Unknown',
      'description': 'Disease information not available in database.',
      'symptoms': ['Unable to identify specific symptoms'],
      'treatments': ['Consult with agricultural expert', 'Take clear photos for further analysis'],
    };

    return Disease(
      name: _formatDiseaseName(label),
      scientificName: info['scientificName'],
      severity: info['severity'],
      description: info['description'],
      symptoms: List<String>.from(info['symptoms']),
      treatments: List<String>.from(info['treatments']),
      detectedAt: DateTime.now(),
      confidence: confidence,
    );
  }

  String _formatDiseaseName(String label) {
    return label
        .split('_')
        .map((word) => word[0].toUpperCase() + word.substring(1))
        .join(' ');
  }

  List<String> getAllDiseaseLabels() {
    return _diseaseInfo.keys.toList();
  }
}
