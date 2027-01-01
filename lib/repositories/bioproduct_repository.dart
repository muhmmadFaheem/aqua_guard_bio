import 'dart:convert';
import 'package:flutter/services.dart';
import '../models/disease_biocontrol_model.dart';
import '../models/marine_enzyme_model.dart';

class BioproductRepository {
  Map<String, dynamic>? _cachedData;

  Future<Map<String, dynamic>> _loadJson() async {
    if (_cachedData != null) return _cachedData!;
    final raw = await rootBundle.loadString(
      'assets/data/marine_bioproducts.json',
    );
    _cachedData = json.decode(raw) as Map<String, dynamic>;
    return _cachedData!;
  }

  Future<DiseaseBiocontrolModel?> getBiocontrolForDisease(
    String predictedLabel,
  ) async {
    final data = await _loadJson();
    final map = data['disease_biocontrols'] as Map<String, dynamic>;
    final cleanLabel = predictedLabel.trim();

    if (map.containsKey(cleanLabel)) {
      return DiseaseBiocontrolModel.fromJson(cleanLabel, map[cleanLabel]);
    }
    return null;
  }

  Future<List<MarineEnzymeModel>> getMarineEnzymes() async {
    final data = await _loadJson();
    final list = data['marine_enzymes'] as List<dynamic>;
    return list.map((e) => MarineEnzymeModel.fromJson(e)).toList();
  }
}
