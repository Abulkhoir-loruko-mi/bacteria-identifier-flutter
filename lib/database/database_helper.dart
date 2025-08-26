// database/database_helper.dart
import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../models/bacteria.dart';

/// Manages SQLite database operations for bacteria data
class DatabaseHelper {
  static final DatabaseHelper _instance = DatabaseHelper._internal();
  static Database? _database;

  DatabaseHelper._internal();
  factory DatabaseHelper() => _instance;

  /// Get database instance, create if doesn't exist
  Future<Database> get database async {
    _database ??= await _initDatabase();
    return _database!;
  }

  /// Initialize database and create tables
  Future<Database> _initDatabase() async {
    String path = join(await getDatabasesPath(), 'bacteria.db');
    return await openDatabase(
      path,
      version: 1,
      onCreate: _createTables,
    );
  }

  /// Create bacteria table with all identification parameters
  Future<void> _createTables(Database db, int version) async {
    await db.execute('''
      CREATE TABLE bacteria (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        genus TEXT NOT NULL,
        species TEXT NOT NULL,
        gram_stain TEXT NOT NULL,
        morphology TEXT NOT NULL,
        arrangement TEXT NOT NULL,
        
        -- Enzyme tests (0=negative, 1=positive, null=variable/unknown)
        catalase INTEGER,
        oxidase INTEGER,
        coagulase INTEGER,
        urease INTEGER,
        indole INTEGER,
        nitratase INTEGER,
        dnase INTEGER,
        
        -- Sugar fermentation
        glucose_fermentation INTEGER,
        lactose_fermentation INTEGER,
        sucrose_fermentation INTEGER,
        mannitol_fermentation INTEGER,
        xylose_fermentation INTEGER,
        
        -- Growth characteristics
        oxygen_requirement TEXT NOT NULL,
        hemolysis INTEGER,
        motility INTEGER,
        spore_forming INTEGER,
        acid_fast INTEGER,
        
        -- Media growth
        mac_conkey_growth INTEGER,
        blood_agar_growth INTEGER,
        manitol_salt_agar INTEGER,
        eosin_methylene_blue INTEGER,
        
        -- Additional tests
        voges_proskauer TEXT,
        methyl_red TEXT,
        citrate INTEGER,
        h2s_production INTEGER,
        
        common_name TEXT NOT NULL,
        
        UNIQUE(genus, species)
      )
    ''');
  }

  /// Insert new bacteria into database
  Future<int> insertBacteria(Bacteria bacteria) async {
    final db = await database;
    return await db.insert('bacteria', bacteria.toMap());
  }

  /// Get all bacteria from database
  Future<List<Bacteria>> getAllBacteria() async {
    final db = await database;
    final maps = await db.query('bacteria');
    return maps.map((map) => Bacteria.fromMap(map)).toList();
  }

  /// Search bacteria by characteristics
  Future<List<Bacteria>> searchBacteria({
    String? gramStain,
    String? morphology,
    bool? catalase,
    bool? oxidase,
    bool? coagulase,
    bool? urease,
    bool? indole,
    bool? nitratase,
    bool? dnase,
    bool? glucoseFermentation,
    bool? lactoseFermentation,
    bool? sucroseFermentation,
    bool? mannitolFermentation,
    bool? xyloseFermentation,
    String? oxygenRequirement,
    bool? hemolysis,
    bool? motility,
    bool? sporeForming,
    bool? acidFast,
    bool? macConkeyGrowth,
    bool? bloodAgarGrowth,
    bool? manitolSaltAgar,
    bool? embAgar,
    String? vogesProskauer,
    String? methylRed,
    bool? citrate,
    bool? h2sProduction,
    String? commonName,


    // Add more search parameters as needed
  }) async {
    final db = await database;
    String whereClause = '1=1';
    List<dynamic> whereArgs = [];

    if (gramStain != null) {
      whereClause += ' AND gram_stain = ?';
      whereArgs.add(gramStain);
    }
    if (morphology != null) {
      whereClause += ' AND morphology = ?';
      whereArgs.add(morphology);
    }
    if (catalase != null) {
      whereClause += ' AND catalase = ?';
      whereArgs.add(catalase ? 1 : 0);
    }
    if (oxidase != null) {
      whereClause += ' AND oxidase = ?';
      whereArgs.add(oxidase ? 1 : 0);
    }
    if (coagulase != null) {
      whereClause += ' AND coagulase = ?';
      whereArgs.add(coagulase ? 1 : 0);
    }
    if (urease != null) {
      whereClause += ' AND urease = ?';
      whereArgs.add(urease ? 1 : 0);
    }
    if (indole != null) {
      whereClause += ' AND indole = ?';
      whereArgs.add(indole ? 1 : 0);
    }
    if (nitratase != null) {
      whereClause += ' AND nitratase = ?';
      whereArgs.add(nitratase ? 1 : 0);
    }
    if (dnase != null) {
      whereClause += ' AND dnase = ?';
      whereArgs.add(dnase ? 1 : 0);
    }
    if (glucoseFermentation != null) {
      whereClause += ' AND glucose_fermentation = ?';
      whereArgs.add(glucoseFermentation ? 1 : 0);
    }
    if (lactoseFermentation != null) {
      whereClause += ' AND lactose_fermentation = ?';
      whereArgs.add(lactoseFermentation ? 1 : 0);
    }
    if (sucroseFermentation != null) {
      whereClause += ' AND sucrose_fermentation = ?';
      whereArgs.add(sucroseFermentation ? 1 : 0);
    }
    if (mannitolFermentation != null) {
      whereClause += ' AND mannitol_fermentation = ?';
      whereArgs.add(mannitolFermentation ? 1 : 0);
    }
    if (xyloseFermentation != null) {
      whereClause += ' AND xylose_fermentation = ?';
      whereArgs.add(xyloseFermentation ? 1 : 0);
    }
    if (oxygenRequirement != null) {
      whereClause += ' AND oxygen_requirement = ?';
      whereArgs.add(oxygenRequirement);
    }
    if (hemolysis != null) {
      whereClause += ' AND hemolysis = ?';
      whereArgs.add(hemolysis ? 1 : 0);
    }
    if (motility != null) {
      whereClause += ' AND motility = ?';
      whereArgs.add(motility ? 1 : 0);
    }
    if (sporeForming != null) {
      whereClause += ' AND spore_forming = ?';
      whereArgs.add(sporeForming ? 1 : 0);
    }
    if (acidFast != null) {
      whereClause += ' AND acid_fast = ?';
      whereArgs.add(acidFast ? 1 : 0);
    }
    if (macConkeyGrowth != null) {
      whereClause += ' AND mac_conkey_growth = ?';
      whereArgs.add(macConkeyGrowth ? 1 : 0);
    }
    if (bloodAgarGrowth != null) {
      whereClause += ' AND blood_agar_growth = ?';
      whereArgs.add(bloodAgarGrowth ? 1 : 0);
    }
    if (manitolSaltAgar != null) {
      whereClause += ' AND manitol_salt_agar = ?';
      whereArgs.add(manitolSaltAgar ? 1 : 0);
    }
    if (embAgar != null) {
      whereClause += ' AND eosin_methylene_blue = ?';
      whereArgs.add(embAgar ? 1 : 0);
    }
    if (vogesProskauer != null) {
      whereClause += ' AND voges_proskauer = ?';
      whereArgs.add(vogesProskauer);
    }
    if (methylRed != null) {
      whereClause += ' AND methyl_red = ?';
      whereArgs.add(methylRed);
    }
    if (citrate != null) {
      whereClause += ' AND citrate = ?';
      whereArgs.add(citrate ? 1 : 0);
    }
    if (h2sProduction != null) {
      whereClause += ' AND h2s_production = ?';
      whereArgs.add(h2sProduction ? 1 : 0);
    }
    if (commonName != null) {
      whereClause += ' AND common_name = ?';
      whereArgs.add(commonName);
    }

    final maps = await db.query('bacteria', where: whereClause, whereArgs: whereArgs);
    return maps.map((map) => Bacteria.fromMap(map)).toList();
  }
}