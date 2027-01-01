import 'package:aqua_guard_bio/models/marine_enzyme_model.dart';
import 'package:aqua_guard_bio/repositories/bioproduct_repository.dart';
import 'package:get/get.dart';

class EnzymeController extends GetxController {
  final BioproductRepository _repository = BioproductRepository();

  final RxList<MarineEnzymeModel> allEnzymes = <MarineEnzymeModel>[].obs;
  final RxList<MarineEnzymeModel> filteredEnzymes = <MarineEnzymeModel>[].obs;
  final RxString searchQuery = ''.obs;
  final RxBool isLoading = true.obs;

  @override
  void onInit() {
    super.onInit();
    loadEnzymes();
  }

  Future<void> loadEnzymes() async {
    isLoading.value = true;
    final list = await _repository.getMarineEnzymes();
    allEnzymes.assignAll(list);
    filteredEnzymes.assignAll(list);
    isLoading.value = false;
  }

  void filterEnzymes(String query) {
    searchQuery.value = query;
    if (query.trim().isEmpty) {
      filteredEnzymes.assignAll(allEnzymes);
    } else {
      final q = query.toLowerCase();
      filteredEnzymes.assignAll(
        allEnzymes.where(
          (e) =>
              e.name.toLowerCase().contains(q) ||
              e.sourceOrganism.toLowerCase().contains(q) ||
              e.application.toLowerCase().contains(q),
        ),
      );
    }
  }
}
