// screens/identification_wizard.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/bacteria.dart';
import '../services/identification_service.dart';
import '../providers/test_provider.dart';

/// Multi-step wizard for bacterial identification
class IdentificationWizard extends StatefulWidget {
  @override
  _IdentificationWizardState createState() => _IdentificationWizardState();
}

class _IdentificationWizardState extends State<IdentificationWizard> {
  PageController _pageController = PageController();
  int _currentStep = 0;
  final int _totalSteps = 4;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Bacteria Identification'),
        backgroundColor: Colors.blue[700],
      ),
      body: Column(
        children: [
          // Progress indicator
          _buildProgressIndicator(),

          // Wizard pages
          Expanded(
            child: PageView(
              controller: _pageController,
              physics: NeverScrollableScrollPhysics(), // Disable swipe
              children: [
                _BasicMorphologyStep(),
                _BiochemicalTestsStep(),
                _GrowthCharacteristicsStep(),
                _ResultsStep(),
              ],
            ),
          ),

          // Navigation buttons
          _buildNavigationButtons(),
        ],
      ),
    );
  }

  /// Shows current step progress
  Widget _buildProgressIndicator() {
    return Container(
      padding: EdgeInsets.all(16),
      child: Row(
        children: List.generate(_totalSteps, (index) {
          return Expanded(
            child: Container(
              height: 4,
              margin: EdgeInsets.symmetric(horizontal: 2),
              decoration: BoxDecoration(
                color: index <= _currentStep ? Colors.blue : Colors.grey[300],
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          );
        }),
      ),
    );
  }

  /// Navigation buttons at bottom
  Widget _buildNavigationButtons() {
    return Container(
      padding: EdgeInsets.all(16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // Back button
          _currentStep > 0
              ? ElevatedButton(
            onPressed: _previousStep,
            child: Text('Back'),
            style: ElevatedButton.styleFrom(backgroundColor: Colors.grey),
          )
              : SizedBox(),

          // Next/Identify button
          ElevatedButton(
            onPressed: _currentStep < _totalSteps - 1 ? _nextStep : _identify,
            child: Text(_currentStep < _totalSteps - 1 ? 'Next' : 'Identify'),
            style: ElevatedButton.styleFrom(backgroundColor: Colors.blue[700]),
          ),
        ],
      ),
    );
  }

  void _nextStep() {
    if (_currentStep < _totalSteps - 1) {
      setState(() => _currentStep++);
      _pageController.nextPage(
        duration: Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    }
  }

  void _previousStep() {
    if (_currentStep > 0) {
      setState(() => _currentStep--);
      _pageController.previousPage(
        duration: Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    }
  }

  void _identify() async {
    final testProvider = Provider.of<TestProvider>(context, listen: false);
    final results = await IdentificationService().identifyBacteria(
        testProvider.getTestResults()
    );

    // Show results in next step
    setState(() => _currentStep++);
    _pageController.nextPage(
      duration: Duration(milliseconds: 300),
      curve: Curves.easeInOut,
    );
  }
}

/// Step 1: Basic morphology and gram stain
class _BasicMorphologyStep extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Consumer<TestProvider>(
      builder: (context, testProvider, child) {
        return Padding(
          padding: EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Step 1: Basic Characteristics',
                  style: Theme.of(context).textTheme.headlineSmall),
              SizedBox(height: 20),

              // Gram Stain
              Text('Gram Stain Result:', style: TextStyle(fontWeight: FontWeight.bold)),
              Row(
                children: [
                  Expanded(
                    child: RadioListTile<String>(
                      title: Text('Positive'),
                      value: 'positive',
                      groupValue: testProvider.gramStain,
                      onChanged: testProvider.setGramStain,
                    ),
                  ),
                  Expanded(
                    child: RadioListTile<String>(
                      title: Text('Negative'),
                      value: 'negative',
                      groupValue: testProvider.gramStain,
                      onChanged: testProvider.setGramStain,
                    ),
                  ),
                ],
              ),

              SizedBox(height: 20),

              // Morphology
              Text('Cell Shape:', style: TextStyle(fontWeight: FontWeight.bold)),
              DropdownButtonFormField<String>(
                value: testProvider.morphology,
                decoration: InputDecoration(border: OutlineInputBorder()),
                items: ['cocci', 'rods', 'spirals'].map((String value) {
                  return DropdownMenuItem<String>(
                    value: value,
                    child: Text(value.toUpperCase()),
                  );
                }).toList(),
                onChanged: testProvider.setMorphology,
                hint: Text('Select cell shape'),
              ),
            ],
          ),
        );
      },
    );
  }
}
/// Step 2: Biochemical tests
class _BiochemicalTestsStep extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Consumer<TestProvider>(
      builder: (context, testProvider, child) {
        return Padding(
          padding: EdgeInsets.all(20),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Step 2: Biochemical Tests',
                    style: Theme.of(context).textTheme.headlineSmall),
                SizedBox(height: 20),

                // Catalase Test
                _buildTestTile(
                  'Catalase Test',
                  'Tests for catalase enzyme production',
                  testProvider.catalase,
                  testProvider.setCatalase,
                ),

                // Oxidase Test
                _buildTestTile(
                  'Oxidase Test',
                  'Tests for cytochrome c oxidase',
                  testProvider.oxidase,
                  testProvider.setOxidase,
                ),

                // Coagulase Test (if Gram positive)
                if (testProvider.gramStain == 'positive')
                  _buildTestTile(
                    'Coagulase Test',
                    'Tests for coagulase enzyme (Staph species)',
                    testProvider.coagulase,
                    testProvider.setCoagulase,
                  ),

                // Urease Test
                _buildTestTile(
                  'Urease Test',
                  'Tests for urease enzyme production',
                  testProvider.urease,
                  testProvider.setUrease,
                ),

                // Indole Test (if Gram negative)
                if (testProvider.gramStain == 'negative')
                  _buildTestTile(
                    'Indole Test',
                    'Tests for indole production from tryptophan',
                    testProvider.indole,
                    testProvider.setIndole,
                  ),

                // Lactose Fermentation
                _buildTestTile(
                  'Lactose Fermentation',
                  'Tests ability to ferment lactose sugar',
                  testProvider.lactoseFermentation,
                  testProvider.setLactoseFermentation,
                ),
                SizedBox(height: 20),
                // Nitratase Test
                _buildTestTile(
                  'Nitratase Test',
                  'Tests for nitratase enzyme production',
                  testProvider.nitratase,
                  testProvider.setNitratase,
                ),
                SizedBox(height: 20),
                // DNAse Test
                _buildTestTile(
                  'DNAse Test',
                  'Tests for DNAse enzyme production',
                  testProvider.dnase,
                  testProvider.setDnase,
                ),
                SizedBox(height: 20),
                // Glucose Fermentation
                _buildTestTile(
                  'Glucose Fermentation',
                  'Tests ability to ferment glucose sugar',
                  testProvider.glucoseFermentation,
                  testProvider.setGlucoseFermentation,
                ),
                SizedBox(height: 20),
                // Sucrose Fermentation
                _buildTestTile(
                  'Sucrose Fermentation',
                  'Tests ability to ferment sucrose sugar',
                  testProvider.sucroseFermentation,
                  testProvider.setSucroseFermentation,
                ),
                SizedBox(height: 20),
                // Xylitol Fermentation
                _buildTestTile(
                  'Xylose Fermentation',
                  'Tests ability to ferment xylose sugar',
                  testProvider.xyloseFermentation,
                  testProvider.setXyloseFermentation,
                ),
                SizedBox(height: 20),
                

                // Mannitol Fermentation
                _buildTestTile(
                  'Mannitol Fermentation',
                  'Tests ability to ferment mannitol',
                  testProvider.mannitolFermentation,
                  testProvider.setMannitolFermentation,
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  /// Builds a test result tile with positive/negative/unknown options
  Widget _buildTestTile(String title, String description, bool? value, Function(bool?) onChanged) {
    return Card(
      margin: EdgeInsets.symmetric(vertical: 8),
      child: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
            Text(description, style: TextStyle(color: Colors.grey[600], fontSize: 14)),
            SizedBox(height: 10),
            Row(
              children: [
                Expanded(
                  child: RadioListTile<bool?>(
                    title: Text('Positive'),
                    value: true,
                    groupValue: value,
                    onChanged: onChanged,
                    dense: true,
                  ),
                ),
                Expanded(
                  child: RadioListTile<bool?>(
                    title: Text('Negative'),
                    value: false,
                    groupValue: value,
                    onChanged: onChanged,
                    dense: true,
                  ),
                ),
                Expanded(
                  child: RadioListTile<bool?>(
                    title: Text('Unknown'),
                    value: null,
                    groupValue: value,
                    onChanged: onChanged,
                    dense: true,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

/// Step 3: Growth characteristics and media
class _GrowthCharacteristicsStep extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Consumer<TestProvider>(
      builder: (context, testProvider, child) {
        return Padding(
          padding: EdgeInsets.all(20),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Step 3: Growth Characteristics',
                    style: Theme.of(context).textTheme.headlineSmall),
                SizedBox(height: 20),

                // Oxygen Requirements
                Text('Oxygen Requirements:', style: TextStyle(fontWeight: FontWeight.bold)),
                SizedBox(height: 10),
                ...['aerobic', 'anaerobic', 'facultative'].map((requirement) {
                  return RadioListTile<String>(
                    title: Text(requirement.toUpperCase()),
                    value: requirement,
                    groupValue: testProvider.oxygenRequirement,
                    onChanged: testProvider.setOxygenRequirement,
                  );
                }).toList(),

                SizedBox(height: 20),

                // Hemolysis on Blood Agar
                _buildTestTile(
                  'Hemolysis (Blood Agar)',
                  'Beta = complete, Alpha = partial, Gamma = none',
                  testProvider.hemolysis,
                  testProvider.setHemolysis,
                ),
                SizedBox(height: 20),
                

                // Motility
                _buildTestTile(
                  'Motility Test',
                  'Tests if bacteria can move independently',
                  testProvider.motility,
                  testProvider.setMotility,
                ),
                SizedBox(height: 20),
                

                // MacConkey Agar Growth (Gram negative)
                if (testProvider.gramStain == 'negative')
                  _buildTestTile(
                    'MacConkey Agar Growth',
                    'Growth on selective medium for Gram negatives',
                    testProvider.macConkeyGrowth,
                    testProvider.setMacConkeyGrowth,
                  ),
                SizedBox(height: 20),
                

                // Mannitol Salt Agar (Gram positive)
                if (testProvider.gramStain == 'positive')
                  _buildTestTile(
                    'Mannitol Salt Agar Growth',
                    'Selective for Staphylococcus species',
                    testProvider.manitolSaltAgar,
                    testProvider.setManitolSaltAgar,
                  ),
                SizedBox(height: 20),
                

                // Spore Formation
                _buildTestTile(
                  'Spore Formation',
                  'Ability to form endospores',
                  testProvider.sporeForming,
                  testProvider.setSporeForming,
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildTestTile(String title, String description, bool? value, Function(bool?) onChanged) {
    return Card(
      margin: EdgeInsets.symmetric(vertical: 8),
      child: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
            Text(description, style: TextStyle(color: Colors.grey[600], fontSize: 14)),
            SizedBox(height: 10),
            Row(
              children: [
                Expanded(
                  child: RadioListTile<bool?>(
                    title: Text('Positive'),
                    value: true,
                    groupValue: value,
                    onChanged: onChanged,
                    dense: true,
                  ),
                ),
                Expanded(
                  child: RadioListTile<bool?>(
                    title: Text('Negative'),
                    value: false,
                    groupValue: value,
                    onChanged: onChanged,
                    dense: true,
                  ),
                ),
                Expanded(
                  child: RadioListTile<bool?>(
                    title: Text('Unknown'),
                    value: null,
                    groupValue: value,
                    onChanged: onChanged,
                    dense: true,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

/// Step 4: Results display
class _ResultsStep extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Consumer<TestProvider>(
      builder: (context, testProvider, child) {
        return FutureBuilder<List<BacteriaMatch>>(
          future: IdentificationService().identifyBacteria(testProvider.getTestResults()),
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return Center(child: CircularProgressIndicator());
            }

            if (!snapshot.hasData || snapshot.data!.isEmpty) {
              return Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.search_off, size: 80, color: Colors.grey),
                    Text('No matches found', style: TextStyle(fontSize: 18)),
                    Text('Try adjusting your test results'),
                  ],
                ),
              );
            }

            return Padding(
              padding: EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Identification Results',
                      style: Theme.of(context).textTheme.headlineSmall),
                  SizedBox(height: 20),

                  Expanded(
                    child: ListView.builder(
                      itemCount: snapshot.data!.length,
                      itemBuilder: (context, index) {
                        final match = snapshot.data![index];
                        return Card(
                          margin: EdgeInsets.symmetric(vertical: 8),
                          child: ListTile(
                            leading: CircleAvatar(
                              backgroundColor: _getConfidenceColor(match.confidence),
                              child: Text(
                                '${(match.confidence * 100).round()}%',
                                style: TextStyle(color: Colors.white, fontSize: 12),
                              ),
                            ),
                            title: Text(
                              match.bacterium.commonName ?? 'Unknown Bacteria',
                              style: TextStyle(fontWeight: FontWeight.bold),
                            ),
                            subtitle: Text(
                              '${match.bacterium.genus} ${match.bacterium.species}',
                              style: TextStyle(fontStyle: FontStyle.italic),
                            ),
                            trailing: Icon(Icons.arrow_forward_ios),
                            onTap: () {
                              
                              // Navigate to detailed bacteria info
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => BacteriaInfoScreen(bacterium: match.bacterium),
                                ),
                              );
                            },
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }

  Color _getConfidenceColor(double confidence) {
    if (confidence >= 0.8) return Colors.green;
    if (confidence >= 0.6) return Colors.orange;
    return Colors.red;
  }
}

class BacteriaInfoScreen extends StatelessWidget {
  final Bacteria bacterium;

  const BacteriaInfoScreen({Key? key, required this.bacterium}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(bacterium.commonName ?? 'Bacteria Details'),
      ),
      body: SingleChildScrollView( // Added SingleChildScrollView
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Genus: ${bacterium.genus}', style: TextStyle(fontSize: 18)),
              Text('Species: ${bacterium.species}', style: TextStyle(fontSize: 18)),
              Text('Gram Stain: ${bacterium.gramStain}', style: TextStyle(fontSize: 18)),
              Text('Morphology: ${bacterium.morphology}', style: TextStyle(fontSize: 18)),
              Text('Arrangement: ${bacterium.arrangement}', style: TextStyle(fontSize: 18)),
              SizedBox(height: 16),
              Text('Biochemical Tests:', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              Text('Catalase: ${bacterium.catalase == true ? 'Positive' : (bacterium.catalase == false ? 'Negative' : 'Unknown')}', style: TextStyle(fontSize: 16)),
              Text('Oxidase: ${bacterium.oxidase == true ? 'Positive' : (bacterium.oxidase == false ? 'Negative' : 'Unknown')}', style: TextStyle(fontSize: 16)),
              Text('Coagulase: ${bacterium.coagulase == true ? 'Positive' : (bacterium.coagulase == false ? 'Negative' : 'Unknown')}', style: TextStyle(fontSize: 16)),
              Text('Urease: ${bacterium.urease == true ? 'Positive' : (bacterium.urease == false ? 'Negative' : 'Unknown')}', style: TextStyle(fontSize: 16)),
              Text('Indole: ${bacterium.indole == true ? 'Positive' : (bacterium.indole == false ? 'Negative' : 'Unknown')}', style: TextStyle(fontSize: 16)),
              Text('Nitratase: ${bacterium.nitratase == true ? 'Positive' : (bacterium.nitratase == false ? 'Negative' : 'Unknown')}', style: TextStyle(fontSize: 16)),
              Text('DNAse: ${bacterium.dnase == true ? 'Positive' : (bacterium.dnase == false ? 'Negative' : 'Unknown')}', style: TextStyle(fontSize: 16)),
              Text('Glucose Fermentation: ${bacterium.glucoseFermentation == true ? 'Positive' : (bacterium.glucoseFermentation == false ? 'Negative' : 'Unknown')}', style: TextStyle(fontSize: 16)),
              Text('Lactose Fermentation: ${bacterium.lactoseFermentation == true ? 'Positive' : (bacterium.lactoseFermentation == false ? 'Negative' : 'Unknown')}', style: TextStyle(fontSize: 16)),
              Text('Mannitol Fermentation: ${bacterium.manitolFermentation == true ? 'Positive' : (bacterium.manitolFermentation == false ? 'Negative' : 'Unknown')}', style: TextStyle(fontSize: 16)),
              Text('Sucrose Fermentation: ${bacterium.sucroseFermentation == true ? 'Positive' : (bacterium.sucroseFermentation == false ? 'Negative' : 'Unknown')}', style: TextStyle(fontSize: 16)),
              Text('Xylose Fermentation: ${bacterium.xyloseFermentation == true ? 'Positive' : (bacterium.xyloseFermentation == false ? 'Negative' : 'Unknown')}', style: TextStyle(fontSize: 16)),
              SizedBox(height: 16),
              Text('Growth Characteristics:', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              Text('Hemolysis: ${bacterium.hemolysis == true ? 'Positive' : (bacterium.hemolysis == false ? 'Negative' : 'Unknown')}', style: TextStyle(fontSize: 16)),
              Text('Motility: ${bacterium.motility == true ? 'Positive' : (bacterium.motility == false ? 'Negative' : 'Unknown')}', style: TextStyle(fontSize: 16)),
              Text('Spore Formation: ${bacterium.sporeForming == true ? 'Positive' : (bacterium.sporeForming == false ? 'Negative' : 'Unknown')}', style: TextStyle(fontSize: 16)),
              SizedBox(height: 16),
              Text('Media Growth:', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              Text('MacConkey Growth: ${bacterium.macConkeyGrowth == true ? 'Positive' : (bacterium.macConkeyGrowth == false ? 'Negative' : 'Unknown')}', style: TextStyle(fontSize: 16)),
              Text('Blood Agar Growth: ${bacterium.bloodAgarGrowth == true ? 'Positive' : (bacterium.bloodAgarGrowth == false ? 'Negative' : 'Unknown')}', style: TextStyle(fontSize: 16)),
              Text('Mannitol Salt Agar Growth: ${bacterium.manitolSaltAgar == true ? 'Positive' : (bacterium.manitolSaltAgar == false ? 'Negative' : 'Unknown')}', style: TextStyle(fontSize: 16)),
              Text('Eosin Methylene Blue Growth: ${bacterium.eosinMethyleneBlue == true ? 'Positive' : (bacterium.eosinMethyleneBlue == false ? 'Negative' : 'Unknown')}', style: TextStyle(fontSize: 16)),
              SizedBox(height: 16),
              Text('Additional Tests:', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              Text('Voges-Proskauer: ${bacterium.vogesProskauer}', style: TextStyle(fontSize: 16)),
              Text('Methyl Red: ${bacterium.methylRed}', style: TextStyle(fontSize: 16)),
              Text('Citrate: ${bacterium.citrate == true ? 'Positive' : (bacterium.citrate == false ? 'Negative' : 'Unknown')}', style: TextStyle(fontSize: 16)),
              Text('H2S Production: ${bacterium.h2sProduction == true ? 'Positive' : (bacterium.h2sProduction == false ? 'Negative' : 'Unknown')}', style: TextStyle(fontSize: 16)),
              



              // Add more details about the bacterium here
            ],
          ),
        ),
      ),
    );
  }
}
