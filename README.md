# 🌊 AquaGuard Bio

**Offline AI-Powered Marine Biotechnology, Enzyme Discovery & Aquaculture Bio-Control Suite**

[![Flutter](https://shields.io)](https://flutter.dev)
[![TensorFlow Lite](https://shields.io)](https://tensorflow.org)
[![Architecture](https://shields.io)]()
[![Domain](https://shields.io)]()

---

## 📌 Project Overview

**AquaGuard Bio** is an offline-first mobile decision-support and wet-lab utility application designed for **Marine Biotechnology, Sustainable Aquaculture, and Blue Biorefinery** workflows. 

Developed to bridge analytical wet-lab biotechnology with edge AI, the application replaces synthetic chemical antibiotics in aquaculture with **marine-derived bioproducts** (biopolymers, sulfated polysaccharides, and marine probiotics) while providing biochemical reference and quality control (QC) tools for therapeutic marine enzymes.

---

## ✨ Core Modules & Scientific Features

### 1. 🔬 AI Aquaculture Pathogen & Bio-Control Scanner (Offline TFLite)
* **Edge AI Diagnostics:** Runs a custom-trained **MobileNetV2** deep learning model locally on Android via `tflite_flutter` without requiring internet connectivity.
* **7-Class Classification:** Identifies key aquaculture health states including *Aeromoniasis*, *Bacterial Gill Disease*, *Bacterial Red Disease*, *Saprolegniasis (Fungal)*, *Parasitic Infections*, *White Tail Viral Disease*, and *Healthy Specimens*.
* **Marine Bioproduct Mapping:** Automatically maps detected pathogens to eco-friendly marine interventions—such as **Quaternized Marine Chitosan + Carrageenan Hydrogels**, **Fucoidan/Ulvan Extracts**, **Marine *Bacillus* Probiotics**, and **Microalgal Astaxanthin Boosters**—complete with dosage protocols and lab QC checks.

### 2. 🧬 Marine Therapeutic & Industrial Enzyme Explorer
* Searchable biochemical database of high-value enzymes isolated from marine microorganisms (*Halomonas elongata*, *Marine Streptomyces*, *Pseudoalteromonas*, and *Vibrio alginolyticus*).
* **Featured Research Profile:** Includes **Glutaminase-Free Marine L-Asparaginase (`EC 3.5.1.1`)** detailing optimal pH (`7.5–8.5`), halotolerance (`up to 10% NaCl`), Nesslerization assay parameters (`450 nm`), and dual applications in acute lymphoblastic leukemia (ALL) therapeutics and seafood acrylamide mitigation.
* Covers **Marine Chitinase**, **Alginate Lyase**, and **Cold-Active Marine Proteases** for marine waste valorization.

### 3. 🧪 Wet-Lab Assay & Trace Metal QC Calculator
* **Enzyme Specific Activity Calculator:** Computes **Volumetric Activity (U/mL)** and **Specific Activity (U/mg)** from spectrophotometric assay outputs (e.g., μmol NH₃ released in L-Asparaginase Nesslerization assays) and total protein concentration.
* **Trace Metal Compliance Checker:** Evaluates marine bioproduct and aquaculture samples against permissible heavy metal safety thresholds (Pb ≤ 0.3 ppm, Cd ≤ 0.05 ppm) aligned with AAS / ICP-OES analytical lab standards.

---

## 📱 Application Screenshots

| AI Pathogen Detection & Biopolymer Protocol | Healthy Specimen & Microalgal Booster |
| :---: | :---: |
| <img src="screenshots/ai_scanner_disease_fish.jpg" width="260" alt="AI Disease Detection"/> | <img src="screenshots/ai_scanner_healthy_fish.jpg" width="260" alt="Healthy Fish Detection"/> |

| Marine L-Asparaginase Explorer | Wet-Lab Specific Activity & QC Calculator |
| :---: | :---: |
| <img src="screenshots/marine_enzymes.jpg" width="260" alt="Marine Enzymes Explorer"/> | <img src="screenshots/lab_qc_calculator.jpg" width="260" alt="Lab and QC Calculator"/> |

---

## 🧠 Model Training & Performance (Google Colab)

* **Architecture:** Transfer Learning with `MobileNetV2` (`224x224x3` RGB input) + Global Average Pooling + Dropout (`0.3`) + Softmax classifier.
* **Dataset:** Freshwater & Aquaculture Fish Disease Dataset (7 classes across `Train` and `Test` splits).
* **Deployment:** Exported to `.tflite` format (`assets/ml/aquaguard_model.tflite`) for sub-second offline mobile inference.
* **Training Notebook:** Available in [`ml_training/`](ml_training/).

<p align="center">
  <img src="screenshots/training_accuracy.png" width="520" alt="Model Training and Validation Accuracy"/>
</p>

---

## 🏗️ Project Architecture

Built using **Clean MVC Architecture** with **GetX** for reactive state management:

```text
assets/
├── data/
│   └── marine_bioproducts.json          # Offline marine bioproduct & enzyme knowledge base
└── ml/
    ├── aquaguard_model.tflite           # Trained MobileNetV2 TFLite model
    └── labels.txt                       # 7 aquaculture health & pathogen class labels

lib/
├── main.dart
├── core/
│   └── constant/
│       ├── app_colors.dart              # Deep Ocean Navy & Bio-Teal scientific palette
│       └── theme/
│           └── app_theme.dart
├── models/
│   ├── disease_biocontrol_model.dart    # Pathogen-to-bioproduct data model
│   └── marine_enzyme_model.dart         # Marine enzyme biochemical profile model
├── repositories/
│   └── bioproduct_repository.dart       # Offline JSON loader & query repository
├── services/
│   └── tflite_service.dart              # Offline TensorFlow Lite inference service
├── controllers/
│   ├── scanner_controller.dart
│   ├── enzyme_controller.dart
│   └── lab_qc_controller.dart
└── views/
    ├── home_view.dart
    ├── scanner_view.dart
    ├── enzyme_explorer_view.dart
    └── lab_qc_view.dart

## bash
git clone https://github.com/muhmmadFaheem/aqua_guard_bio.git
cd aqua_guard_bio


