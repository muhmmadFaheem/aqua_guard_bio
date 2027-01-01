import 'package:aqua_guard_bio/core/constant/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/lab_qc_controller.dart';

class LabQcView extends StatelessWidget {
  const LabQcView({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<LabQcController>();

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Card(
            color: AppColors.cardWhite,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Enzyme Specific Activity Calculator',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: AppColors.primaryNavy,
                    ),
                  ),
                  const Text(
                    'Supports L-Asparaginase (Nesslerization) & Marine Hydrolase Assays',
                    style: TextStyle(fontSize: 12, color: AppColors.textMuted),
                  ),
                  const SizedBox(height: 14),
                  _numField(
                    controller.micromolesCtrl,
                    'Product Released (μmol, e.g. NH3)',
                  ),
                  _numField(
                    controller.reactionTimeCtrl,
                    'Incubation Time (minutes)',
                  ),
                  _numField(
                    controller.enzymeVolCtrl,
                    'Enzyme Volume Used (mL)',
                  ),
                  _numField(
                    controller.proteinConcCtrl,
                    'Total Protein Concentration (mg/mL)',
                  ),
                  const SizedBox(height: 10),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primaryNavy,
                        foregroundColor: Colors.white,
                      ),
                      onPressed: controller.calculateEnzymeActivity,
                      child: const Text('Calculate U/mL & Specific Activity'),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Obx(
                    () => Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: AppColors.seafoamLight,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Volumetric Activity: ${controller.volumetricActivity.value.toStringAsFixed(2)} U/mL',
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              color: AppColors.primaryNavy,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            'Specific Activity: ${controller.specificActivity.value.toStringAsFixed(2)} U/mg',
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              color: AppColors.bioTeal,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          Card(
            color: AppColors.cardWhite,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Marine Bioproduct Trace Metal QC',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: AppColors.primaryNavy,
                    ),
                  ),
                  const Text(
                    'Analytical Compliance Check (AAS / ICP-OES Standards)',
                    style: TextStyle(fontSize: 12, color: AppColors.textMuted),
                  ),
                  const SizedBox(height: 14),
                  _numField(
                    controller.leadPpmCtrl,
                    'Lead (Pb) Concentration (ppm)',
                  ),
                  _numField(
                    controller.cadmiumPpmCtrl,
                    'Cadmium (Cd) Concentration (ppm)',
                  ),
                  const SizedBox(height: 10),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.bioTeal,
                        foregroundColor: Colors.white,
                      ),
                      onPressed: controller.checkMetalCompliance,
                      child: const Text('Verify Safety Compliance'),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Obx(
                    () => Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: controller.isQcCompliant.value
                            ? AppColors.safeGreen.withOpacity(0.12)
                            : AppColors.alertCoral.withOpacity(0.12),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        controller.qcStatus.value,
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                          color: controller.isQcCompliant.value
                              ? AppColors.safeGreen
                              : AppColors.alertCoral,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _numField(TextEditingController ctrl, String label) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: TextField(
        controller: ctrl,
        keyboardType: const TextInputType.numberWithOptions(decimal: true),
        decoration: InputDecoration(
          labelText: label,
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 12,
            vertical: 10,
          ),
        ),
      ),
    );
  }
}
