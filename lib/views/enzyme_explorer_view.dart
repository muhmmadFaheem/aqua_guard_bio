import 'package:aqua_guard_bio/core/constant/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/enzyme_controller.dart';

class EnzymeExplorerView extends StatelessWidget {
  const EnzymeExplorerView({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<EnzymeController>();

    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          TextField(
            onChanged: controller.filterEnzymes,
            decoration: InputDecoration(
              hintText: 'Search L-Asparaginase, Chitinase, Halomonas...',
              prefixIcon: const Icon(Icons.search, color: AppColors.bioTeal),
              filled: true,
              fillColor: AppColors.cardWhite,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(14),
                borderSide: BorderSide.none,
              ),
            ),
          ),
          const SizedBox(height: 14),
          Expanded(
            child: Obx(() {
              if (controller.isLoading.value) {
                return const Center(child: CircularProgressIndicator());
              }
              return ListView.builder(
                itemCount: controller.filteredEnzymes.length,
                itemBuilder: (context, index) {
                  final enz = controller.filteredEnzymes[index];
                  return Card(
                    color: AppColors.cardWhite,
                    margin: const EdgeInsets.only(bottom: 12),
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
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 10,
                                  vertical: 4,
                                ),
                                decoration: BoxDecoration(
                                  color: AppColors.seafoamLight,
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: Text(
                                  enz.highlightTag,
                                  style: const TextStyle(
                                    color: AppColors.bioTeal,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 12,
                                  ),
                                ),
                              ),
                              Text(
                                enz.ecNumber,
                                style: const TextStyle(
                                  color: AppColors.textMuted,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 8),
                          Text(
                            enz.name,
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: AppColors.primaryNavy,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            'Source: ${enz.sourceOrganism}',
                            style: const TextStyle(
                              fontStyle: FontStyle.italic,
                              color: AppColors.textMuted,
                            ),
                          ),
                          const Divider(height: 20),
                          Text(
                            'Optimal Conditions: pH ${enz.optimalPh} | ${enz.optimalTemp}',
                            style: const TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            'Application: ${enz.application}',
                            style: const TextStyle(fontSize: 13),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            'Assay: ${enz.assayMethod}',
                            style: const TextStyle(
                              fontSize: 12.5,
                              color: AppColors.bioTeal,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              );
            }),
          ),
        ],
      ),
    );
  }
}
