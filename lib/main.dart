// main.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'providers/test_provider.dart';
import 'screens/home_screen.dart';
import 'screens/identification_wizard.dart';
import 'database/database_helper.dart';
import 'database/seed_data.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize database and seed data on first run
  await _initializeDatabase();

  runApp(BacteriaIdentifierApp());
}

/// Initialize database and populate with seed data
Future<void> _initializeDatabase() async {
  final dbHelper = DatabaseHelper();
  final db = await dbHelper.database;

  // Check if data already exists
  final result = await db.rawQuery('SELECT COUNT(*) as count FROM bacteria');
  final count = result.first['count'] as int;

  // Seed database if empty
  if (count == 0) {
    await SeedData.seedDatabase();
    print('Database seeded with initial bacteria data');
  }
}

class BacteriaIdentifierApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => TestProvider()),
      ],
      child: MaterialApp(
        title: 'Bacteria Identifier',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          primarySwatch: Colors.blue,
          visualDensity: VisualDensity.adaptivePlatformDensity,
          appBarTheme: AppBarTheme(
            elevation: 2,
            centerTitle: true,
          ),
        ),
        initialRoute: '/',
        routes: {
          '/': (context) => HomeScreen(),
          '/identify': (context) => IdentificationWizard(),
        },
      ),
    );
  }
}