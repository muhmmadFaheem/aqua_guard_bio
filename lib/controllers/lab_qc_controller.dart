import 'package:flutter/material.dart';
import 'package:get/get.dart';

class LabQcController extends GetxController {
  // Enzyme Specific Activity Inputs (e.g., L-Asparaginase Nesslerization)
  final micromolesCtrl = TextEditingController();
  final reactionTimeCtrl = TextEditingController(text: '30');
  final enzymeVolCtrl = TextEditingController(text: '0.1');
  final proteinConcCtrl = TextEditingController();

  final RxDouble volumetricActivity = 0.0.obs; // U/mL
  final RxDouble specificActivity = 0.0.obs;   // U/mg

  // Heavy Metal / Water QC Inputs (PCSIR Standards)
  final leadPpmCtrl = TextEditingController();
  final cadmiumPpmCtrl = TextEditingController();
  final RxString qcStatus = 'Enter trace metal values to verify compliance'.obs;
  final RxBool isQcCompliant = true.obs;

  void calculateEnzymeActivity() {
    final umol = double.tryParse(micromolesCtrl.text) ?? 0;
    final time = double.tryParse(reactionTimeCtrl.text) ?? 1;
    final vol = double.tryParse(enzymeVolCtrl.text) ?? 1;
    final protein = double.tryParse(proteinConcCtrl.text) ?? 0;

    if (time <= 0 || vol <= 0) return;

    // 1 Unit (U) = 1 umol product released per minute
    final uPerMl = umol / (time * vol);
    volumetricActivity.value = uPerMl;

    if (protein > 0) {
      specificActivity.value = uPerMl / protein;
    } else {
      specificActivity.value = 0.0;
    }
  }

  void checkMetalCompliance() {
    final pb = double.tryParse(leadPpmCtrl.text) ?? 0.0;
    final cd = double.tryParse(cadmiumPpmCtrl.text) ?? 0.0;

    // Standard aquaculture / marine bioproduct permissible limits (Pb <= 0.3 ppm, Cd <= 0.05 ppm)
    if (pb <= 0.3 && cd <= 0.05) {
      isQcCompliant.value = true;
      qcStatus.value = 'COMPLIANT: Trace metals within safe marine bioproduct limits.';
    } else {
      isQcCompliant.value = false;
      qcStatus.value = 'NON-COMPLIANT: Exceeds permissible limit (Pb ≤ 0.3 ppm, Cd ≤ 0.05 ppm).';
    }
  }
}
