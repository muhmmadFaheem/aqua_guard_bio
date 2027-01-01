

# AquaGuard Bio

**Offline AI-Assisted Marine Biotechnology, Enzyme Reference & Aquaculture Bio-Control Suite**

`Flutter 3.x` · `TensorFlow Lite (MobileNetV2)` · `Clean MVC + GetX` · `Marine Biotechnology`

## Project Overview

AquaGuard Bio is an offline-first mobile decision-support and wet-lab utility prototype built for Marine Biotechnology, Sustainable Aquaculture, and Blue Biorefinery workflows.

Designed to connect analytical wet-lab concepts with on-device machine learning, the application screens aquaculture specimen images, suggests candidate marine-derived bio-control alternatives (biopolymers, sulfated polysaccharides, and marine probiotics) for further research evaluation, and provides reference calculators for enzyme assays and trace metal screening.

## Core Modules & Scientific Features

### 1. AI Aquaculture Pathogen & Bio-Control Scanner (Offline TFLite)
* **Edge AI Screening:** Runs a transfer-learned **MobileNetV2** model locally on Android via `tflite_flutter` without requiring an internet connection.
* **7-Class Classification:** Screens images across seven aquaculture health categories: *Aeromoniasis*, *Bacterial Gill Disease*, *Bacterial Red Disease*, *Saprolegniasis* (Fungal), *Parasitic Infections*, *White Tail Viral Disease*, and *Healthy Specimens*.
* **Candidate Marine Bioproduct Mapping:** Links predicted categories to literature-inspired candidate interventions—such as Quaternized Marine Chitosan + Carrageenan Hydrogels, Fucoidan/Ulvan Extracts, Marine *Bacillus* Probiotics, and Microalgal Astaxanthin Boosters—along with reference notes and lab QC reminders.

### 2. Marine Therapeutic & Industrial Enzyme Explorer
* **Searchable Reference Catalog:** Curated biochemical profiles of enzymes reported from marine microorganisms (*Halomonas elongata*, marine *Streptomyces*, *Pseudoalteromonas*, and *Vibrio alginolyticus*).
* **Featured Profile:** Includes glutaminase-free marine **L-Asparaginase** (`EC 3.5.1.1`), detailing reference optimal conditions (`pH 7.5–8.5`, `37 °C`, halotolerance up to `10% NaCl`), Nesslerization assay parameters (`450 nm`), and research applications in acute lymphoblastic leukemia (ALL) therapeutics and seafood acrylamide mitigation.
* **Additional Entries:** Covers Marine Chitinase, Alginate Lyase, and Cold-Active Marine Proteases for marine waste valorization.

### 3. Wet-Lab Assay & Trace Metal QC Calculator
* **Enzyme Specific Activity Calculator:** Computes Volumetric Activity (`U/mL`) and Specific Activity (`U/mg`) from spectrophotometric assay inputs (e.g., `µmol NH3` released in L-Asparaginase Nesslerization assays) and total protein concentration.
* **Trace Metal Screening Check:** Compares user-entered AAS / ICP-OES concentrations against built-in reference screening thresholds (`Pb ≤ 0.3 ppm`, `Cd ≤ 0.05 ppm`, wet-weight fish muscle benchmark). Because regulatory limits vary by matrix (e.g., finfish muscle vs. bivalve molluscs vs. dried macroalgae), users must verify final compliance against current EU Regulation or Codex Alimentarius standards for their exact sample matrix.

## Application Screenshots

| AI Pathogen Detection & Biopolymer Protocol | Healthy Specimen & Microalgal Booster |
| :---: | :---: |
| ![AI Pathogen Detection](screenshots/ai_scanner_disease_fish.jpg) | ![Healthy Specimen](screenshots/ai_scanner_healthy_fish.jpg) |

| Marine L-Asparaginase Explorer | Wet-Lab Specific Activity & QC Calculator |
| :---: | :---: |
| ![Enzyme Explorer](screenshots/marine_enzymes.jpg) | ![Lab QC Calculator](screenshots/lab_qc_calculator.jpg) |

## Model Training & Performance (Google Colab)
* **Architecture:** Transfer learning with `MobileNetV2` (`224×224×3` RGB input) + Global Average Pooling + Dropout (`0.3`) + Softmax classifier.
* **Dataset:** Freshwater & Aquaculture Fish Disease Dataset (`7` classes across train and test splits).
* **Deployment:** Exported to `.tflite` format (`assets/ml/aquaguard_model.tflite`) for offline mobile inference.
* **Training Notebook:** Available in the repository root as [`Aqua_Guard_Bio.ipynb`](./Aqua_Guard_Bio.ipynb).
* **Model Accuracy:** Over 20 epochs (`0–19`), training accuracy rises from ~0.32 to ~0.82 and validation accuracy rises from ~0.52 to ~0.86 (dropout applied during training explains why validation stays slightly above training). Planned updates include reporting per-class test F1-scores and a confusion matrix on a held-out test set.


![AquaGuard Bio Model Accuracy](screenshots/training_accuracy.png)

## Project Architecture

Built using Clean MVC Architecture with GetX for reactive state management:

```text
assets/
├── data/
│   └── marine_bioproducts.json       # Offline marine bioproduct & enzyme entries
└── ml/
    ├── aquaguard_model.tflite        # Trained MobileNetV2 TFLite model
    └── labels.txt                    # 7 aquaculture health class labels

lib/
├── main.dart
├── core/
│   ├── constant/
│   │   └── app_colors.dart           # Deep Ocean Navy & Bio-Teal palette
│   └── theme/
│       └── app_theme.dart
├── models/
│   ├── disease_biocontrol_model.dart # Pathogen-to-bioproduct mapping model
│   └── marine_enzyme_model.dart      # Marine enzyme biochemistry model
├── repositories/
│   └── bioproduct_repository.dart    # Offline JSON loader & query layer
├── services/
│   └── tflite_service.dart           # Offline TensorFlow Lite inference
├── controllers/
│   ├── scanner_controller.dart
│   ├── enzyme_controller.dart
│   └── lab_qc_controller.dart
└── views/
    ├── home_view.dart
    ├── scanner_view.dart
    ├── enzyme_explorer_view.dart
    └── lab_qc_view.dart
```

## Scientific Scope & Limitations
* This application is an educational and research-support prototype, not a certified veterinary diagnostic tool or a replacement for prescribed antimicrobial therapy.
* Suggested marine bioproducts represent candidate research directions from published literature and require experimental validation before field application.
* Enzyme kinetic and assay parameters should be cross-checked against primary literature and databases (such as BRENDA and UniProt) for specific strains.


