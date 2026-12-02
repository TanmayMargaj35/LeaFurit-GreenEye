import 'dart:convert';
import 'dart:typed_data';
import 'package:flutter/services.dart';
import 'package:image/image.dart' as img;
import 'package:tflite_flutter/tflite_flutter.dart';

class ModelService {
  static final ModelService _instance = ModelService._internal();
  factory ModelService() => _instance;
  ModelService._internal();

  Interpreter? _interpreter;
  List<String> _labels = [];
  bool _isLoaded = false;

  final int modelInputSize = 224;

  bool get isLoaded => _isLoaded;

  Future<void> loadModel({
    String modelPath = "assets/model/disease_model.tflite",
    String labelPath = "assets/model/label_map.json",
  }) async {
    if (_isLoaded) return;

    try {
      _interpreter = await Interpreter.fromAsset(modelPath);
      print('Model loaded successfully');
    } catch (e) {
      print('Error loading model: $e');
      rethrow;
    }

    try {
      final String jsonStr = await rootBundle.loadString(labelPath);
      final Map<String, dynamic> map = json.decode(jsonStr);

      final int maxIndex = map.values.fold<int>(
        0,
        (prev, el) => (el as int) > prev ? el as int : prev,
      );
      _labels = List<String>.filled(maxIndex + 1, '');
      map.forEach((key, value) {
        final int idx = value as int;
        _labels[idx] = key;
      });
      print('Labels loaded: ${_labels.length} classes');
    } catch (e) {
      print('Error loading labels: $e');
      rethrow;
    }

    _isLoaded = true;
  }

  Future<Map<String, dynamic>> classifyImage(Uint8List imageBytes) async {
    if (!_isLoaded) {
      throw Exception('Model not loaded. Call loadModel() first.');
    }
    if (_interpreter == null) {
      throw Exception('Interpreter is null');
    }

    img.Image? oriImage = img.decodeImage(imageBytes);
    if (oriImage == null) {
      throw Exception('Could not decode image bytes');
    }

    img.Image resized = img.copyResize(
      oriImage,
      width: modelInputSize,
      height: modelInputSize,
    );

    final inputShape = _interpreter!.getInputTensor(0).shape;
    final inputType = _interpreter!.getInputTensor(0).type;

    List<List<List<List<double>>>> input;

    if (inputType == TensorType.float32) {
      input = List.generate(
        1,
        (b) => List.generate(
          modelInputSize,
          (y) => List.generate(
            modelInputSize,
            (x) {
              final pixel = resized.getPixel(x, y);
              return [
                pixel.r / 255.0,
                pixel.g / 255.0,
                pixel.b / 255.0,
              ];
            },
          ),
        ),
      );
    } else {
      input = List.generate(
        1,
        (b) => List.generate(
          modelInputSize,
          (y) => List.generate(
            modelInputSize,
            (x) {
              final pixel = resized.getPixel(x, y);
              return [
                pixel.r.toDouble(),
                pixel.g.toDouble(),
                pixel.b.toDouble(),
              ];
            },
          ),
        ),
      );
    }

    final outputShape = _interpreter!.getOutputTensor(0).shape;
    final outputType = _interpreter!.getOutputTensor(0).type;

    var output = List.filled(1, List<double>.filled(outputShape[1], 0.0));

    _interpreter!.run(input, output);

    List<double> scores = output[0];

    int topIdx = 0;
    double topScore = scores[0];
    for (int i = 1; i < scores.length; i++) {
      if (scores[i] > topScore) {
        topScore = scores[i];
        topIdx = i;
      }
    }

    String label = (topIdx < _labels.length) ? _labels[topIdx] : 'unknown';

    double confidence = _scoreToConfidence(scores, topIdx);

    return {
      'label': label,
      'index': topIdx,
      'confidence': confidence,
      'raw_score': topScore,
    };
  }

  double _scoreToConfidence(List<double> scores, int idx) {
    try {
      final maxScore = scores.reduce((a, b) => a > b ? a : b);
      final List<double> exps = scores.map((s) => _exp(s - maxScore)).toList();
      final double sumExp = exps.reduce((a, b) => a + b);
      return exps[idx] / sumExp;
    } catch (_) {
      final minS = scores.reduce((a, b) => a < b ? a : b);
      final maxS = scores.reduce((a, b) => a > b ? a : b);
      if ((maxS - minS).abs() < 1e-6) return 0.0;
      return (scores[idx] - minS) / (maxS - minS);
    }
  }

  double _exp(double x) {
    if (x > 20) return 485165195.4097903;
    if (x < -20) return 0.0;
    double result = 1.0;
    double term = 1.0;
    for (int i = 1; i < 20; i++) {
      term *= x / i;
      result += term;
    }
    return result;
  }

  void close() {
    _interpreter?.close();
    _interpreter = null;
    _isLoaded = false;
  }
}
