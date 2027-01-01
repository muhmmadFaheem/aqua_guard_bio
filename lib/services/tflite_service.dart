import 'dart:io';
import 'package:flutter/services.dart';
import 'package:image/image.dart' as img;
import 'package:tflite_flutter/tflite_flutter.dart';

class TfliteService {
  Interpreter? _interpreter;
  List<String> _labels = [];

  Future<void> initModel() async {
    if (_interpreter != null) return;
    _interpreter = await Interpreter.fromAsset('assets/ml/aquaguard_model.tflite');
    final rawLabels = await rootBundle.loadString('assets/ml/labels.txt');
    _labels = rawLabels
        .split('\n')
        .map((e) => e.trim())
        .where((e) => e.isNotEmpty)
        .toList();
  }

  Future<Map<String, dynamic>> classifyImage(
    File imageFile,
    void Function(String step) onStep,
  ) async {
    onStep('Step 1: Loading Model...');
    await Future.delayed(const Duration(milliseconds: 30));
    await initModel();

    onStep('Step 2: Reading Image...');
    await Future.delayed(const Duration(milliseconds: 30));
    final bytes = await imageFile.readAsBytes();
    final decoded = img.decodeImage(bytes);
    if (decoded == null) throw Exception('Image decode failed');

    onStep('Step 3: Resizing to 224x224...');
    await Future.delayed(const Duration(milliseconds: 30));
    final resized = img.copyResize(decoded, width: 224, height: 224);

    onStep('Step 4: Building Input Tensor...');
    await Future.delayed(const Duration(milliseconds: 30));
    final input = List.generate(
      1,
      (_) => List.generate(
        224,
        (y) => List.generate(
          224,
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

    onStep('Step 5: Running Inference...');
    await Future.delayed(const Duration(milliseconds: 30));
    final output = List.generate(1, (_) => List.filled(_labels.length, 0.0));
    _interpreter!.run(input, output);

    final scores = output[0];
    int maxIdx = 0;
    double maxScore = scores[0];
    for (int i = 1; i < scores.length; i++) {
      if (scores[i] > maxScore) {
        maxScore = scores[i];
        maxIdx = i;
      }
    }

    return {
      'label': _labels[maxIdx],
      'confidence': maxScore * 100,
    };
  }

  void dispose() {
    _interpreter?.close();
  }
}
