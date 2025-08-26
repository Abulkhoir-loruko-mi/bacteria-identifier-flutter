// providers/test_provider.dart
import 'package:flutter/foundation.dart';
import '../services/identification_service.dart';

/// Manages test results state throughout identification wizard
class TestProvider with ChangeNotifier {
  // Basic characteristics
  String? _gramStain;
  String? _morphology;
  String? _arrangement;
  String? _oxygenRequirement;

  // Enzyme tests
  bool? _catalase;
  bool? _oxidase;
  bool? _coagulase;
  bool? _urease;
  bool? _indole;
  bool? _nitratase;
  bool? _dnase;

  // Sugar fermentation tests
  bool? _glucoseFermentation;
  bool? _lactoseFermentation;
  bool? _sucroseFermentation; // Corrected typo
  bool? _mannitolFermentation;
  bool? _xyloseFermentation;

  // Growth characteristics
  bool? _hemolysis;
  bool? _motility;
  bool? _sporeForming;
  bool? _acidFast;

  // Media growth tests
  bool? _macConkeyGrowth;
  bool? _bloodAgarGrowth;
  bool? _manitolSaltAgar;
  bool? _eosinMethyleneBlue;

  // Additional tests
  String? _vogesProskauer;
  String? _methylRed;
  bool? _citrate;
  bool? _h2sProduction;

  // Getters for basic characteristics
  String? get gramStain => _gramStain;
  String? get morphology => _morphology;
  String? get arrangement => _arrangement;
  String? get oxygenRequirement => _oxygenRequirement;

  // Getters for enzyme tests
  bool? get catalase => _catalase;
  bool? get oxidase => _oxidase;
  bool? get coagulase => _coagulase;
  bool? get urease => _urease;
  bool? get indole => _indole;
  bool? get nitratase => _nitratase;
  bool? get dnase => _dnase;

  // Getters for fermentation tests
  bool? get glucoseFermentation => _glucoseFermentation;
  bool? get lactoseFermentation => _lactoseFermentation;
  bool? get sucroseFermentation => _sucroseFermentation; // Corrected typo
  bool? get mannitolFermentation => _mannitolFermentation;
  bool? get xyloseFermentation => _xyloseFermentation;

  // Getters for growth characteristics
  bool? get hemolysis => _hemolysis;
  bool? get motility => _motility;
  bool? get sporeForming => _sporeForming;
  bool? get acidFast => _acidFast;

  // Getters for media tests
  bool? get macConkeyGrowth => _macConkeyGrowth;
  bool? get bloodAgarGrowth => _bloodAgarGrowth;
  bool? get manitolSaltAgar => _manitolSaltAgar;
  bool? get eosinMethyleneBlue => _eosinMethyleneBlue;

  // Getters for additional tests
  String? get vogesProskauer => _vogesProskauer;
  String? get methylRed => _methylRed;
  bool? get citrate => _citrate;
  bool? get h2sProduction => _h2sProduction;

  // Setters for basic characteristics
  void setGramStain(String? value) {
    _gramStain = value;
    notifyListeners();
  }

  void setMorphology(String? value) {
    _morphology = value;
    notifyListeners();
  }

  void setArrangement(String? value) {
    _arrangement = value;
    notifyListeners();
  }

  void setOxygenRequirement(String? value) {
    _oxygenRequirement = value;
    notifyListeners();
  }

  // Setters for enzyme tests
  void setCatalase(bool? value) {
    _catalase = value;
    notifyListeners();
  }

  void setOxidase(bool? value) {
    _oxidase = value;
    notifyListeners();
  }

  void setCoagulase(bool? value) {
    _coagulase = value;
    notifyListeners();
  }

  void setUrease(bool? value) {
    _urease = value;
    notifyListeners();
  }

  void setIndole(bool? value) {
    _indole = value;
    notifyListeners();
  }

  void setNitratase(bool? value) {
    _nitratase = value;
    notifyListeners();
  }

  void setDnase(bool? value) {
    _dnase = value;
    notifyListeners();
  }

  // Setters for fermentation tests
  void setGlucoseFermentation(bool? value) {
    _glucoseFermentation = value;
    notifyListeners();
  }

  void setLactoseFermentation(bool? value) {
    _lactoseFermentation = value;
    notifyListeners();
  }

  void setSucroseFermentation(bool? value) { // Corrected typo
    _sucroseFermentation = value;
    notifyListeners();
  }

  void setMannitolFermentation(bool? value) {
    _mannitolFermentation = value;
    notifyListeners();
  }

  void setXyloseFermentation(bool? value) {
    _xyloseFermentation = value;
    notifyListeners();
  }

  // Setters for growth characteristics
  void setHemolysis(bool? value) {
    _hemolysis = value;
    notifyListeners();
  }

  void setMotility(bool? value) {
    _motility = value;
    notifyListeners();
  }

  void setSporeForming(bool? value) {
    _sporeForming = value;
    notifyListeners();
  }

  void setAcidFast(bool? value) {
    _acidFast = value;
    notifyListeners();
  }

  // Setters for media tests
  void setMacConkeyGrowth(bool? value) {
    _macConkeyGrowth = value;
    notifyListeners();
  }

  void setBloodAgarGrowth(bool? value) {
    _bloodAgarGrowth = value;
    notifyListeners();
  }

  void setManitolSaltAgar(bool? value) {
    _manitolSaltAgar = value;
    notifyListeners();
  }

  void setEosinMethyleneBlue(bool? value) {
    _eosinMethyleneBlue = value;
    notifyListeners();
  }

  // Setters for additional tests
  void setVogesProskauer(String? value) {
    _vogesProskauer = value;
    notifyListeners();
  }

  void setMethylRed(String? value) {
    _methylRed = value;
    notifyListeners();
  }

  void setCitrate(bool? value) {
    _citrate = value;
    notifyListeners();
  }

  void setH2sProduction(bool? value) {
    _h2sProduction = value;
    notifyListeners();
  }

  /// Convert current state to TestResults object for identification
  TestResults getTestResults() {
    return TestResults(
      // Positional arguments (must be in this exact order and all present)
      _coagulase,
      _urease,
      _indole,
      _nitratase,
      _dnase,
      _glucoseFermentation,
      _lactoseFermentation,
      _sucroseFermentation, // Corrected typo from _sucroseFementation
      _mannitolFermentation,
      _xyloseFermentation,
      _oxygenRequirement,
      _hemolysis,
      _motility,
      _sporeForming,
      _acidFast,
      _macConkeyGrowth,
      _bloodAgarGrowth,
      _manitolSaltAgar,
      _vogesProskauer,
      _methylRed,
      _citrate,
      _h2sProduction,
      null, // commonName - TestProvider doesn't have a field for this, passing null
      _eosinMethyleneBlue,

      // Named arguments
      gramStain: _gramStain,
      morphology: _morphology,
      catalase: _catalase,
      oxidase: _oxidase,
    );
  }

  /// Reset all test results to initial state
  void resetTests() {
    _gramStain = null;
    _morphology = null;
    _arrangement = null;
    _oxygenRequirement = null;
    _catalase = null;
    _oxidase = null;
    _coagulase = null;
    _urease = null;
    _indole = null;
    _nitratase = null;
    _dnase = null;
    _glucoseFermentation = null;
    _lactoseFermentation = null;
    _sucroseFermentation = null; // Corrected typo
    _mannitolFermentation = null;
    _xyloseFermentation = null;
    _hemolysis = null;
    _motility = null;
    _sporeForming = null;
    _acidFast = null;
    _macConkeyGrowth = null;
    _bloodAgarGrowth = null;
    _manitolSaltAgar = null;
    _eosinMethyleneBlue = null;
    _vogesProskauer = null;
    _methylRed = null;
    _citrate = null;
    _h2sProduction = null;
    notifyListeners();
  }

  /// Get completion percentage for progress tracking
  double getCompletionPercentage() {
    int totalFields = 28; // Updated count based on TestResults constructor + arrangement
    int completedFields = 0;

    // Fields used in TestResults constructor
    if (_gramStain != null) completedFields++;
    if (_morphology != null) completedFields++;
    if (_catalase != null) completedFields++;
    if (_oxidase != null) completedFields++;
    if (_coagulase != null) completedFields++;
    if (_urease != null) completedFields++;
    if (_indole != null) completedFields++;
    if (_nitratase != null) completedFields++;
    if (_dnase != null) completedFields++;
    if (_glucoseFermentation != null) completedFields++;
    if (_lactoseFermentation != null) completedFields++;
    if (_sucroseFermentation != null) completedFields++;
    if (_mannitolFermentation != null) completedFields++;
    if (_xyloseFermentation != null) completedFields++;
    if (_oxygenRequirement != null) completedFields++;
    if (_hemolysis != null) completedFields++;
    if (_motility != null) completedFields++;
    if (_sporeForming != null) completedFields++;
    if (_acidFast != null) completedFields++;
    if (_macConkeyGrowth != null) completedFields++;
    if (_bloodAgarGrowth != null) completedFields++;
    if (_manitolSaltAgar != null) completedFields++;
    if (_eosinMethyleneBlue != null) completedFields++;
    if (_vogesProskauer != null) completedFields++;
    if (_methylRed != null) completedFields++;
    if (_citrate != null) completedFields++;
    if (_h2sProduction != null) completedFields++;
    // commonName is passed as null, so not counted here as 'completed' by user input
    
    // Additional field in provider but not directly in TestResults constructor
    if (_arrangement != null) completedFields++;


    return totalFields > 0 ? completedFields / totalFields : 0.0;
  }
}
