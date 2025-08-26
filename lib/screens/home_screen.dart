// screens/home_screen.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/test_provider.dart';
import '../database/database_helper.dart';

/// Main home screen with app overview and navigation
class HomeScreen extends StatelessWidget {
  final DatabaseHelper _dbHelper = DatabaseHelper();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Bacteria Identifier'),
        backgroundColor: Colors.blue[700],
      ),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Welcome section
            Text(
              'Welcome to Bacteria Identifier',
              style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 10),
            Text(
              'Identify bacterial species using Bergey\'s Manual classification system',
              style: TextStyle(fontSize: 16, color: Colors.grey[600]),
            ),
            SizedBox(height: 30),

            // Database stats card
            _buildStatsCard(context),
            SizedBox(height: 30),

            // Main action button
            SizedBox(
              width: double.infinity,
              height: 60,
              child: ElevatedButton.icon(
                onPressed: () => _startIdentification(context),
                icon: Icon(Icons.search, size: 28,color: Colors.white,),
                label: Text(
                  'Start Identification',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold,color: Colors.white),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue[700],
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
            ),
            SizedBox(height: 20),

            // Features list
            _buildFeaturesList(),
          ],
        ),
      ),
    );
  }

  /// Shows database statistics
  Widget _buildStatsCard(BuildContext context) {
    return FutureBuilder<List>(
      future: _dbHelper.getAllBacteria(),
      builder: (context, snapshot) {
        final count = snapshot.data?.length ?? 0;
        return Card(
          elevation: 4,
          child: Padding(
            padding: EdgeInsets.all(20),
            child: Row(
              children: [
                Icon(Icons.storage, size: 40, color: Colors.blue[700]),
                SizedBox(width: 20),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Database Status',
                      style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                    ),
                    Text(
                      '$count bacterial species loaded',
                      style: TextStyle(color: Colors.grey[600]),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  /// Shows app features
  Widget _buildFeaturesList() {
    final features = [
      {'icon': Icons.science, 'title': 'Comprehensive Tests', 'desc': '20+ biochemical & morphological tests'},
      {'icon': Icons.trending_up, 'title': 'Confidence Scoring', 'desc': 'Probabilistic identification results'},
      {'icon': Icons.book, 'title': 'Bergey\'s Manual', 'desc': 'Based on standard classification'},
      {'icon': Icons.speed, 'title': 'Fast Results', 'desc': 'Quick identification in 4 simple steps'},
    ];

    return Expanded(
      child: ListView.builder(
        itemCount: features.length,
        itemBuilder: (context, index) {
          final feature = features[index];
          return ListTile(
            leading: CircleAvatar(
              backgroundColor: Colors.blue[100],
              child: Icon(feature['icon'] as IconData, color: Colors.blue[700]),
            ),
            title: Text(feature['title'] as String, style: TextStyle(fontWeight: FontWeight.bold)),
            subtitle: Text(feature['desc'] as String),
          );
        },
      ),
    );
  }

  /// Navigate to identification wizard
  void _startIdentification(BuildContext context) {
    // Reset any previous test data
    Provider.of<TestProvider>(context, listen: false).resetTests();

    Navigator.pushNamed(context, '/identify');
  }
}