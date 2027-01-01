class DiseaseBiocontrolModel {
  final String diseaseLabel;
  final String pathogen;
  final String severity;
  final String bioproductName;
  final String marineSource;
  final String mechanism;
  final String dosageProtocol;
  final String labQcNote;

  DiseaseBiocontrolModel({
    required this.diseaseLabel,
    required this.pathogen,
    required this.severity,
    required this.bioproductName,
    required this.marineSource,
    required this.mechanism,
    required this.dosageProtocol,
    required this.labQcNote,
  });

  factory DiseaseBiocontrolModel.fromJson(
    String label,
    Map<String, dynamic> json,
  ) {
    return DiseaseBiocontrolModel(
      diseaseLabel: label,
      pathogen: json['pathogen'] ?? 'Unknown',
      severity: json['severity'] ?? 'Moderate',
      bioproductName: json['bioproduct_name'] ?? '',
      marineSource: json['marine_source'] ?? '',
      mechanism: json['mechanism'] ?? '',
      dosageProtocol: json['dosage_protocol'] ?? '',
      labQcNote: json['lab_qc_note'] ?? '',
    );
  }
}
