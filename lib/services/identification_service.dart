// services/identification_service.dart
import '../models/bacteria.dart';
import '../database/database_helper.dart';


/// Core identification engine using elimination-based matching
class IdentificationService {
  final DatabaseHelper _dbHelper = DatabaseHelper();

  /// Identifies bacteria based on test results with confidence scoring
  Future<List<BacteriaMatch>> identifyBacteria(TestResults tests) async {
    List<Bacteria> allBacteria = await _dbHelper.getAllBacteria();
    List<BacteriaMatch> matches = [];

    for (Bacteria bacterium in allBacteria) {
      double confidence = _calculateMatch(bacterium, tests);
      if (confidence > 0.3) { // 30% minimum confidence threshold
        matches.add(BacteriaMatch(bacterium, confidence));
      }
    }

    // Sort by confidence (highest first)
    matches.sort((a, b) => b.confidence.compareTo(a.confidence));
    return matches.take(5).toList(); // Return top 5 matches
  }

  /// Calculate match confidence between bacterium and test results
  double _calculateMatch(Bacteria bacterium, TestResults tests) {
    int totalTests = 0;
    int matchingTests = 0;

    // Check each test result against bacterium characteristics
    if (tests.gramStain != null) {
      totalTests++;
      if (bacterium.gramStain == tests.gramStain) matchingTests++;
      else return 0.0; // Gram stain mismatch = immediate elimination
    }

    if (tests.morphology != null) {
      totalTests++;
      if (bacterium.morphology == tests.morphology) matchingTests++;
      else return 0.0; // Morphology mismatch = elimination
    }

    // Biochemical tests (allow for variable results)
    if (tests.catalase != null && bacterium.catalase != null) {
      totalTests++;
      if (bacterium.catalase == tests.catalase) matchingTests++;
    }
    if (tests.coagulase != null && bacterium.coagulase != null) {
      totalTests++;
      if (bacterium.coagulase == tests.coagulase) matchingTests++;
    }
    if (tests.urease != null && bacterium.urease != null) {
      totalTests++;
      if (bacterium.urease == tests.urease) matchingTests++;
    }
    if (tests.indole != null && bacterium. indole != null) {
      totalTests++;
      if (bacterium. indole == tests. indole) matchingTests++;
    }
    if (tests.nitratase != null && bacterium.nitratase != null) {
      totalTests++;
      if (bacterium.nitratase == tests.nitratase) matchingTests++;
    }
    if (tests.dnase != null && bacterium.dnase != null) {
      totalTests++;
      if (bacterium.dnase == tests.dnase) matchingTests++;
    }
    if (tests.glucoseFermentation != null && bacterium.glucoseFermentation != null) {
      totalTests++;
      if (bacterium.glucoseFermentation == tests.glucoseFermentation) matchingTests++;
    }
    if (tests.lactoseFermentation != null && bacterium.lactoseFermentation != null) {
      totalTests++;
      if (bacterium.lactoseFermentation == tests.lactoseFermentation) matchingTests++;
    }
    if (tests.sucroseFermentation != null && bacterium.sucroseFermentation != null) {
      totalTests++;
      if (bacterium.sucroseFermentation == tests.sucroseFermentation) matchingTests++;
    }
    if (tests.manitolFermentation != null && bacterium.manitolFermentation != null) {
      totalTests++;
      if (bacterium.manitolFermentation == tests.manitolFermentation) matchingTests++;
    }
    if (tests.xyloseFermentation != null && bacterium.xyloseFermentation != null) {
      totalTests++;
      if (bacterium.xyloseFermentation == tests.xyloseFermentation) matchingTests++;
    }
    if (tests.oxygenRequirement != null) {
      totalTests++;
      if (bacterium.oxygenRequirement == tests.oxygenRequirement) matchingTests++;
    }
    if (tests.hemolysis != null && bacterium.hemolysis != null) {
      totalTests++;
      if (bacterium.hemolysis == tests.hemolysis) matchingTests++;
    }
    if (tests.motility != null && bacterium.motility != null) {
      totalTests++;
      if (bacterium.motility == tests.motility) matchingTests++;
    }
    if (tests.sporeForming != null && bacterium.sporeForming != null) {
      totalTests++;
      if (bacterium.sporeForming == tests.sporeForming) matchingTests++;
    }
    if (tests.acidFast != null && bacterium.acidFast != null) {
      totalTests++;
      if (bacterium.acidFast == tests.acidFast) matchingTests++;
    }
    if (tests.macConkeyGrowth != null && bacterium.macConkeyGrowth != null) {
      totalTests++;
      if (bacterium.macConkeyGrowth == tests.macConkeyGrowth) matchingTests++;
    }
    if (tests.bloodAgarGrowth != null && bacterium.bloodAgarGrowth != null) {
      totalTests++;
      if (bacterium.bloodAgarGrowth == tests.bloodAgarGrowth) matchingTests++;
    }
    if (tests.manitolSaltAgar != null && bacterium.manitolSaltAgar != null) {
      totalTests++;
      if (bacterium.manitolSaltAgar == tests.manitolSaltAgar) matchingTests++;
    }
    if (tests.eosinMethyleneBlue != null && bacterium.eosinMethyleneBlue != null) {
      totalTests++;
      if (bacterium.eosinMethyleneBlue == tests.eosinMethyleneBlue) matchingTests++;
    }
    if (tests.vogesProskauer != null) {
      totalTests++;
      if (bacterium.vogesProskauer == tests.vogesProskauer) matchingTests++;
    }
    if (tests.methylRed != null) {
      totalTests++;
      if (bacterium.methylRed == tests.methylRed) matchingTests++;
    }
    if (tests.citrate != null && bacterium.citrate != null) {
      totalTests++;
      if (bacterium.citrate == tests.citrate) matchingTests++;
    }
    if (tests.h2sProduction != null && bacterium.h2sProduction != null) {
      totalTests++;
      if (bacterium.h2sProduction == tests.h2sProduction) matchingTests++;
    }
    if (tests.commonName != null) {
      totalTests++;
      if (bacterium.commonName == tests.commonName) matchingTests++;
    }
    

    if (tests.oxidase != null && bacterium.oxidase != null) {
      totalTests++;
      if (bacterium.oxidase == tests.oxidase) matchingTests++;
    }
    
    
    

    // Add more test comparisons...

    return totalTests > 0 ? matchingTests / totalTests : 0.0;
  }
}

/// Represents user's test results
class TestResults {
  final String? gramStain;
  final String? morphology;
  final bool? catalase;
  final bool? oxidase;
  final bool? coagulase;
  final bool? urease;
  final bool? indole;
  final bool? nitratase;
  final bool? dnase;
  final bool? glucoseFermentation;
  final bool? lactoseFermentation;
  final bool? sucroseFermentation;
  final bool? manitolFermentation;
  final bool? xyloseFermentation;
  final String? oxygenRequirement;
  final bool? hemolysis;
  final bool? motility;
  final bool? sporeForming;
  final bool? acidFast;
  final bool? macConkeyGrowth;
  final bool? bloodAgarGrowth;
  final bool? manitolSaltAgar;
  final bool? eosinMethyleneBlue;
  final String? vogesProskauer;
  final String? methylRed;
  final bool? citrate;
  final bool? h2sProduction;
  final String? commonName;

  // Add all other test parameters...

  TestResults(this.coagulase, this.urease, this.indole, this.nitratase, this.dnase, this.glucoseFermentation, this.lactoseFermentation, this.sucroseFermentation, this.manitolFermentation, this.xyloseFermentation, this.oxygenRequirement, this.hemolysis, this.motility, this.sporeForming, this.acidFast, this.macConkeyGrowth, this.bloodAgarGrowth, this.manitolSaltAgar, this.vogesProskauer, this.methylRed, this.citrate, this.h2sProduction, this.commonName, this.eosinMethyleneBlue, {this.gramStain, this.morphology, this.catalase, this.oxidase});
}

/// Bacteria match with confidence score
class BacteriaMatch {
  final Bacteria bacterium;
  final double confidence;

  BacteriaMatch(this.bacterium, this.confidence);
}
