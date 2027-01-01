import 'dart:io';
import 'package:aqua_guard_bio/core/constant/app_colors.dart';
import 'package:aqua_guard_bio/models/disease_biocontrol_model.dart';
import 'package:aqua_guard_bio/repositories/bioproduct_repository.dart';
import 'package:aqua_guard_bio/services/tflite_service.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';

class ScannerController extends GetxController {
  final TfliteService _tfliteService = TfliteService();
  final BioproductRepository _repository = BioproductRepository();
  final ImagePicker _picker = ImagePicker();

  final Rx<File?> selectedImage = Rx<File?>(null);
  final RxBool isAnalyzing = false.obs;
  final RxString predictedLabel = ''.obs;
  final RxDouble confidence = 0.0.obs;
  final Rx<DiseaseBiocontrolModel?> biocontrolResult =
      Rx<DiseaseBiocontrolModel?>(null);

  @override
  void onInit() {
    super.onInit();
    _tfliteService.initModel();
  }

  Future<void> pickAndAnalyze(ImageSource source) async {
    final picked = await _picker.pickImage(
      source: source,
      maxWidth: 512,
      maxHeight: 512,
      imageQuality: 85,
    );
    if (picked == null) return;

    selectedImage.value = File(picked.path);
    isAnalyzing.value = true;
    biocontrolResult.value = null;

    try {
      final result = await _tfliteService.classifyImage(
        selectedImage.value!,
        (_) {},
      );
      predictedLabel.value = result['label'];
      confidence.value = result['confidence'];
      biocontrolResult.value = await _repository.getBiocontrolForDisease(
        predictedLabel.value,
      );
    } catch (e) {
      Get.snackbar(
        'Analysis Error',
        e.toString(),
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: AppColors.alertCoral,
        colorText: AppColors.seafoamLight,
        margin: const EdgeInsets.all(16),
        borderRadius: 12,
        icon: const Icon(Icons.error_outline, color: AppColors.surfaceWhite),
        duration: const Duration(seconds: 4),
      );
    } finally {
      isAnalyzing.value = false;
    }
  }

  @override
  void onClose() {
    _tfliteService.dispose();
    super.onClose();
  }
}
