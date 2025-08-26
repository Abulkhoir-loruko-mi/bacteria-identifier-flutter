// models/bacteria.dart

class Bacteria {
  final int id;
  final String genus;
  final String species;
  final String gramStain;
  final String morphology;
  final String arrangement;

  // Enzyme tests
  final bool? catalase;
  final bool? oxidase;
  final bool? coagulase;
  final bool? urease;
  final bool? indole;
  final bool? nitratase;
  final bool? dnase;

  // Sugar fermentation tests
  final bool? glucoseFermentation;
  final bool? lactoseFermentation;
  final bool? sucroseFermentation;
  final bool? manitolFermentation;
  final bool? xyloseFermentation;

  // Growth characteristics
  final String oxygenRequirement;
  final bool? hemolysis;        // true=beta, false=gamma, null=alpha
  final bool? motility;
  final bool? sporeForming;
  final bool? acidFast;

  // Selective media growth
  final bool? macConkeyGrowth;
  final bool? bloodAgarGrowth;
  final bool? manitolSaltAgar;
  final bool? eosinMethyleneBlue; // EMB agar

  // Additional tests
  final String? vogesProskauer;  // 'positive', 'negative', null
  final String? methylRed;
  final bool? citrate;
  final bool? h2sProduction;

  final String commonName;

  Bacteria({
    required this.id,
    required this.genus,
    required this.species,
    required this.gramStain,
    required this.morphology,
    required this.arrangement,
    this.catalase,
    this.oxidase,
    this.coagulase,
    this.urease,
    this.indole,
    this.nitratase,
    this.dnase,
    this.glucoseFermentation,
    this.lactoseFermentation,
    this.sucroseFermentation,
    this.manitolFermentation,
    this.xyloseFermentation,
    required this.oxygenRequirement,
    this.hemolysis,
    this.motility,
    this.sporeForming,
    this.acidFast,
    this.macConkeyGrowth,
    this.bloodAgarGrowth,
    this.manitolSaltAgar,
    this.eosinMethyleneBlue,
    this.vogesProskauer,
    this.methylRed,
    this.citrate,
    this.h2sProduction,
    required this.commonName,
  });

  // --------- fromMap ----------
  factory Bacteria.fromMap(Map<String, dynamic> map) {
    bool? boolFromInt(dynamic val) =>
        val == null ? null : (val == 1 ? true : false);

    return Bacteria(
      id: map['id'],
      genus: map['genus'],
      species: map['species'],
      gramStain: map['gram_stain'],
      morphology: map['morphology'],
      arrangement: map['arrangement'],

      catalase: boolFromInt(map['catalase']),
      oxidase: boolFromInt(map['oxidase']),
      coagulase: boolFromInt(map['coagulase']),
      urease: boolFromInt(map['urease']),
      indole: boolFromInt(map['indole']),
      nitratase: boolFromInt(map['nitratase']),
      dnase: boolFromInt(map['dnase']),

      glucoseFermentation: boolFromInt(map['glucose_fermentation']),
      lactoseFermentation: boolFromInt(map['lactose_fermentation']),
      sucroseFermentation: boolFromInt(map['sucrose_fermentation']),
      manitolFermentation: boolFromInt(map['mannitol_fermentation']),
      xyloseFermentation: boolFromInt(map['xylose_fermentation']),

      oxygenRequirement: map['oxygen_requirement'],
      hemolysis: boolFromInt(map['hemolysis']),
      motility: boolFromInt(map['motility']),
      sporeForming: boolFromInt(map['spore_forming']),
      acidFast: boolFromInt(map['acid_fast']),

      macConkeyGrowth: boolFromInt(map['mac_conkey_growth']),
      bloodAgarGrowth: boolFromInt(map['blood_agar_growth']),
      manitolSaltAgar: boolFromInt(map['manitol_salt_agar']),
      eosinMethyleneBlue: boolFromInt(map['eosin_methylene_blue']),

      vogesProskauer: map['voges_proskauer'],
      methylRed: map['methyl_red'],
      citrate: boolFromInt(map['citrate']),
      h2sProduction: boolFromInt(map['h2s_production']),

      commonName: map['common_name'],
    );
  }

  // --------- toMap ----------
  Map<String, dynamic> toMap() {
    int? intFromBool(bool? val) =>
        val == null ? null : (val ? 1 : 0);

    return {
      'id': id,
      'genus': genus,
      'species': species,
      'gram_stain': gramStain,
      'morphology': morphology,
      'arrangement': arrangement,

      'catalase': intFromBool(catalase),
      'oxidase': intFromBool(oxidase),
      'coagulase': intFromBool(coagulase),
      'urease': intFromBool(urease),
      'indole': intFromBool(indole),
      'nitratase': intFromBool(nitratase),
      'dnase': intFromBool(dnase),

      'glucose_fermentation': intFromBool(glucoseFermentation),
      'lactose_fermentation': intFromBool(lactoseFermentation),
      'sucrose_fermentation': intFromBool(sucroseFermentation),
      'mannitol_fermentation': intFromBool(manitolFermentation),
      'xylose_fermentation': intFromBool(xyloseFermentation),

      'oxygen_requirement': oxygenRequirement,
      'hemolysis': intFromBool(hemolysis),
      'motility': intFromBool(motility),
      'spore_forming': intFromBool(sporeForming),
      'acid_fast': intFromBool(acidFast),

      'mac_conkey_growth': intFromBool(macConkeyGrowth),
      'blood_agar_growth': intFromBool(bloodAgarGrowth),
      'manitol_salt_agar': intFromBool(manitolSaltAgar),
      'eosin_methylene_blue': intFromBool(eosinMethyleneBlue),

      'voges_proskauer': vogesProskauer,
      'methyl_red': methylRed,
      'citrate': intFromBool(citrate),
      'h2s_production': intFromBool(h2sProduction),

      'common_name': commonName,
    };
  }
}
