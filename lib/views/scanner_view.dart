import 'package:aqua_guard_bio/core/constant/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import '../controllers/scanner_controller.dart';

class ScannerView extends StatelessWidget {
  const ScannerView({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<ScannerController>();

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: AppColors.primaryNavy,
              borderRadius: BorderRadius.circular(16),
            ),
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Aquaculture Pathogen & Bio-Control AI',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 17,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 6),
                Text(
                  'Offline MobileNetV2 diagnostics mapped to marine-derived biopolymers & probiotics.',
                  style: TextStyle(color: Colors.white70, fontSize: 13),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          Obx(() {
            final imgFile = controller.selectedImage.value;
            return Container(
              height: 220,
              decoration: BoxDecoration(
                color: AppColors.cardWhite,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: AppColors.bioTeal.withOpacity(0.4)),
              ),
              child: imgFile == null
                  ? const Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.image_search,
                            size: 48,
                            color: AppColors.bioTeal,
                          ),
                          SizedBox(height: 8),
                          Text(
                            'Capture or upload specimen image',
                            style: TextStyle(color: AppColors.textMuted),
                          ),
                        ],
                      ),
                    )
                  : ClipRRect(
                      borderRadius: BorderRadius.circular(15),
                      child: Image.file(
                        imgFile,
                        fit: BoxFit.cover,
                        width: double.infinity,
                      ),
                    ),
            );
          }),
          const SizedBox(height: 14),
          Row(
            children: [
              Expanded(
                child: ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.bioTeal,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                  ),
                  onPressed: () =>
                      controller.pickAndAnalyze(ImageSource.camera),
                  icon: const Icon(Icons.camera_alt),
                  label: const Text('Camera'),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: OutlinedButton.icon(
                  style: OutlinedButton.styleFrom(
                    foregroundColor: AppColors.primaryNavy,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                  ),
                  onPressed: () =>
                      controller.pickAndAnalyze(ImageSource.gallery),
                  icon: const Icon(Icons.photo_library),
                  label: const Text('Gallery'),
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          Obx(() {
            if (controller.isAnalyzing.value) {
              return const Center(
                child: CircularProgressIndicator(color: AppColors.bioTeal),
              );
            }
            final bio = controller.biocontrolResult.value;
            if (bio == null) return const SizedBox.shrink();

            final isSafe = bio.severity == 'Safe';
            return Card(
              color: AppColors.cardWhite,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: Text(
                            bio.diseaseLabel,
                            style: const TextStyle(
                              fontSize: 17,
                              fontWeight: FontWeight.bold,
                              color: AppColors.primaryNavy,
                            ),
                          ),
                        ),
                        Chip(
                          backgroundColor: isSafe
                              ? AppColors.safeGreen.withOpacity(0.15)
                              : AppColors.alertCoral.withOpacity(0.15),
                          label: Text(
                            '${controller.confidence.value.toStringAsFixed(1)}%',
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              color: isSafe
                                  ? AppColors.safeGreen
                                  : AppColors.alertCoral,
                            ),
                          ),
                        ),
                      ],
                    ),
                    Text(
                      'Pathogen: ${bio.pathogen}',
                      style: const TextStyle(
                        color: AppColors.textMuted,
                        fontSize: 13,
                      ),
                    ),
                    const Divider(height: 24),
                    const Text(
                      'Recommended Marine Bioproduct',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: AppColors.bioTeal,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      bio.bioproductName,
                      style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 10),
                    _infoRow('Marine Source', bio.marineSource),
                    _infoRow('Bio-Mechanism', bio.mechanism),
                    _infoRow('Protocol', bio.dosageProtocol),
                    _infoRow('Lab QC Check', bio.labQcNote),
                  ],
                ),
              ),
            );
          }),
        ],
      ),
    );
  }

  Widget _infoRow(String title, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: RichText(
        text: TextSpan(
          style: const TextStyle(
            color: AppColors.textDark,
            fontSize: 13.5,
            height: 1.4,
          ),
          children: [
            TextSpan(
              text: '$title: ',
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            TextSpan(text: value),
          ],
        ),
      ),
    );
  }
}
