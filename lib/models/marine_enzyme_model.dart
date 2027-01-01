class MarineEnzymeModel {
  final String id;
  final String name;
  final String sourceOrganism;
  final String ecNumber;
  final String optimalPh;
  final String optimalTemp;
  final String application;
  final String assayMethod;
  final String highlightTag;

  MarineEnzymeModel({
    required this.id,
    required this.name,
    required this.sourceOrganism,
    required this.ecNumber,
    required this.optimalPh,
    required this.optimalTemp,
    required this.application,
    required this.assayMethod,
    required this.highlightTag,
  });

  factory MarineEnzymeModel.fromJson(Map<String, dynamic> json) {
    return MarineEnzymeModel(
      id: json['id'] ?? '',
      name: json['name'] ?? '',
      sourceOrganism: json['source_organism'] ?? '',
      ecNumber: json['ec_number'] ?? '',
      optimalPh: json['optimal_ph'] ?? '',
      optimalTemp: json['optimal_temp'] ?? '',
      application: json['application'] ?? '',
      assayMethod: json['assay_method'] ?? '',
      highlightTag: json['highlight_tag'] ?? '',
    );
  }
}
