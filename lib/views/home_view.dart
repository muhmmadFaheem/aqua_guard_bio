import 'package:aqua_guard_bio/core/constant/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/enzyme_controller.dart';
import '../controllers/lab_qc_controller.dart';
import '../controllers/scanner_controller.dart';
import 'enzyme_explorer_view.dart';
import 'lab_qc_view.dart';
import 'scanner_view.dart';

class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  int _currentIndex = 0;

  @override
  void initState() {
    super.initState();
    Get.put(ScannerController());
    Get.put(EnzymeController());
    Get.put(LabQcController());
  }

  final List<Widget> _pages = const [
    ScannerView(),
    EnzymeExplorerView(),
    LabQcView(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Row(
          children: [
            Icon(Icons.biotech, color: AppColors.bioTeal),
            SizedBox(width: 10),
            Text(
              'AquaGuard Bio',
              style: TextStyle(fontWeight: FontWeight.w700),
            ),
          ],
        ),
      ),
      body: _pages[_currentIndex],
      bottomNavigationBar: NavigationBar(
        selectedIndex: _currentIndex,
        backgroundColor: AppColors.cardWhite,
        indicatorColor: AppColors.seafoamLight,
        onDestinationSelected: (idx) => setState(() => _currentIndex = idx),
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.document_scanner_outlined),
            selectedIcon: Icon(
              Icons.document_scanner,
              color: AppColors.bioTeal,
            ),
            label: 'AI Bio-Control',
          ),
          NavigationDestination(
            icon: Icon(Icons.science_outlined),
            selectedIcon: Icon(Icons.science, color: AppColors.bioTeal),
            label: 'Marine Enzymes',
          ),
          NavigationDestination(
            icon: Icon(Icons.calculate_outlined),
            selectedIcon: Icon(Icons.calculate, color: AppColors.bioTeal),
            label: 'Lab & QC',
          ),
        ],
      ),
    );
  }
}
