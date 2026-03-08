import 'package:flutter/material.dart';
import '../profile_button/profile_view_screen.dart';
import '../profile_button/edit_profile_screen.dart';
import '../profile_button/settings_screen.dart';
import 'drivers_screen.dart';

// ═══════════════════════════════════════════════════════════
//  COLORS
// ═══════════════════════════════════════════════════════════
const Color _kRed    = Color(0xFFE10600);
const Color _kBg     = Color(0xFF0F0F0F);
const Color _kCard   = Color(0xFF1C1C1E);

Color _teamColor(String team) {
  switch (team.toLowerCase()) {
    case 'mclaren':        return const Color(0xFFFF8000);
    case 'red bull racing':return const Color(0xFF3671C6);
    case 'ferrari':        return const Color(0xFFE8002D);
    case 'mercedes':       return const Color(0xFF27F4D2);
    case 'williams':       return const Color(0xFF64C4FF);
    case 'aston martin':   return const Color(0xFF229971);
    case 'racing bulls':   return const Color(0xFF6692FF);
    case 'alpine':         return const Color(0xFF0093CC);
    case 'haas':           return const Color(0xFFB6BABD);
    case 'kick sauber':    return const Color(0xFF52E252);
    default:               return Colors.grey;
  }
}

// ═══════════════════════════════════════════════════════════
//  DATA MODELS
// ═══════════════════════════════════════════════════════════

class DriverEntry {
  final String name;
  final String team;
  final String nationality;
  const DriverEntry(this.name, this.team, this.nationality);
}

class SessionEntry {
  final int pos;       // 0 = DNF
  final String driver;
  final String team;
  final String time;   // race time / gap / lap time
  final int laps;
  final int pts;       // -1 = no points
  final bool fastestLap;
  const SessionEntry({
    required this.pos,
    required this.driver,
    required this.team,
    required this.time,
    required this.laps,
    this.pts = -1,
    this.fastestLap = false,
  });
}

class RaceResult {
  final int round;
  final String code;
  final String name;
  final String circuit;
  final String dates;
  final bool hasSprint;
  // session results
  final List<SessionEntry> race;
  final List<SessionEntry> fp1;
  final List<SessionEntry> fp2;
  final List<SessionEntry>? fp3;          // null for sprint weekends
  final List<SessionEntry>? sprintQual;   // sprint weekends only
  final List<SessionEntry>? sprintRace;   // sprint weekends only
  final List<SessionEntry> qualifying;
  final List<SessionEntry> grid;

  const RaceResult({
    required this.round,
    required this.code,
    required this.name,
    required this.circuit,
    required this.dates,
    required this.hasSprint,
    required this.race,
    required this.fp1,
    required this.fp2,
    this.fp3,
    this.sprintQual,
    this.sprintRace,
    required this.qualifying,
    required this.grid,
  });
}

// ═══════════════════════════════════════════════════════════
//  2026 DRIVER STANDINGS
// ═══════════════════════════════════════════════════════════

const List<Map<String, dynamic>> kDriverStandings = [
  {'pos':1,  'name':'Lando Norris',      'nat':'GB', 'team':'McLaren',         'pts':25},
  {'pos':2,  'name':'Oscar Piastri',     'nat':'AU', 'team':'McLaren',         'pts':18},
  {'pos':3,  'name':'Max Verstappen',    'nat':'NL', 'team':'Red Bull Racing', 'pts':15},
  {'pos':4,  'name':'Charles Leclerc',   'nat':'MC', 'team':'Ferrari',         'pts':12},
  {'pos':5,  'name':'Lewis Hamilton',    'nat':'GB', 'team':'Ferrari',         'pts':10},
  {'pos':6,  'name':'George Russell',    'nat':'GB', 'team':'Mercedes',        'pts':8},
  {'pos':7,  'name':'Carlos Sainz',      'nat':'ES', 'team':'Williams',        'pts':6},
  {'pos':8,  'name':'Fernando Alonso',   'nat':'ES', 'team':'Aston Martin',    'pts':4},
  {'pos':9,  'name':'Kimi Antonelli',    'nat':'IT', 'team':'Mercedes',        'pts':2},
  {'pos':10, 'name':'Liam Lawson',       'nat':'NZ', 'team':'Red Bull Racing', 'pts':1},
  {'pos':11, 'name':'Alex Albon',        'nat':'TH', 'team':'Williams',        'pts':0},
  {'pos':12, 'name':'Isack Hadjar',      'nat':'FR', 'team':'Racing Bulls',    'pts':0},
  {'pos':13, 'name':'Yuki Tsunoda',      'nat':'JP', 'team':'Racing Bulls',    'pts':0},
  {'pos':14, 'name':'Lance Stroll',      'nat':'CA', 'team':'Aston Martin',    'pts':0},
  {'pos':15, 'name':'Pierre Gasly',      'nat':'FR', 'team':'Alpine',          'pts':0},
  {'pos':16, 'name':'Jack Doohan',       'nat':'AU', 'team':'Alpine',          'pts':0},
  {'pos':17, 'name':'Nico Hülkenberg',   'nat':'DE', 'team':'Kick Sauber',     'pts':0},
  {'pos':18, 'name':'Gabriel Bortoleto', 'nat':'BR', 'team':'Kick Sauber',     'pts':0},
  {'pos':19, 'name':'Esteban Ocon',      'nat':'FR', 'team':'Haas',            'pts':0},
  {'pos':20, 'name':'Oliver Bearman',    'nat':'GB', 'team':'Haas',            'pts':0},
];

// ═══════════════════════════════════════════════════════════
//  2026 CONSTRUCTOR STANDINGS
// ═══════════════════════════════════════════════════════════

const List<Map<String, dynamic>> kConstructorStandings = [
  {'pos':1,  'team':'McLaren',         'wins':1, 'pts':43,  'color':Color(0xFFFF8000)},
  {'pos':2,  'team':'Ferrari',         'wins':0, 'pts':22,  'color':Color(0xFFE8002D)},
  {'pos':3,  'team':'Red Bull Racing', 'wins':0, 'pts':16,  'color':Color(0xFF3671C6)},
  {'pos':4,  'team':'Mercedes',        'wins':0, 'pts':10,  'color':Color(0xFF27F4D2)},
  {'pos':5,  'team':'Williams',        'wins':0, 'pts':6,   'color':Color(0xFF64C4FF)},
  {'pos':6,  'team':'Aston Martin',    'wins':0, 'pts':4,   'color':Color(0xFF229971)},
  {'pos':7,  'team':'Racing Bulls',    'wins':0, 'pts':0,   'color':Color(0xFF6692FF)},
  {'pos':8,  'team':'Alpine',          'wins':0, 'pts':0,   'color':Color(0xFF0093CC)},
  {'pos':9,  'team':'Haas',            'wins':0, 'pts':0,   'color':Color(0xFFB6BABD)},
  {'pos':10, 'team':'Kick Sauber',     'wins':0, 'pts':0,   'color':Color(0xFF52E252)},
];

// ═══════════════════════════════════════════════════════════
//  RACE RESULTS DATA  (R1 Australia – full, rest are stubs)
// ═══════════════════════════════════════════════════════════

final List<SessionEntry> _auRace = [
  SessionEntry(pos:1,  driver:'Lando Norris',      team:'McLaren',         time:'1:28:45.123', laps:58, pts:25, fastestLap:true),
  SessionEntry(pos:2,  driver:'Max Verstappen',     team:'Red Bull Racing', time:'+13.322',     laps:58, pts:18),
  SessionEntry(pos:3,  driver:'Oscar Piastri',      team:'McLaren',         time:'+17.658',     laps:58, pts:15),
  SessionEntry(pos:4,  driver:'Charles Leclerc',    team:'Ferrari',         time:'+30.111',     laps:58, pts:12),
  SessionEntry(pos:5,  driver:'Lewis Hamilton',     team:'Ferrari',         time:'+38.444',     laps:58, pts:10),
  SessionEntry(pos:6,  driver:'George Russell',     team:'Mercedes',        time:'+46.767',     laps:58, pts:8),
  SessionEntry(pos:7,  driver:'Carlos Sainz',       team:'Williams',        time:'+60.000',     laps:58, pts:6),
  SessionEntry(pos:8,  driver:'Fernando Alonso',    team:'Aston Martin',    time:'+67.333',     laps:58, pts:4),
  SessionEntry(pos:9,  driver:'Liam Lawson',        team:'Red Bull Racing', time:'+73.666',     laps:58, pts:2),
  SessionEntry(pos:10, driver:'Kimi Antonelli',     team:'Mercedes',        time:'+80.000',     laps:58, pts:1),
  SessionEntry(pos:11, driver:'Alex Albon',         team:'Williams',        time:'+87.333',     laps:58),
  SessionEntry(pos:12, driver:'Pierre Gasly',       team:'Alpine',          time:'+94.666',     laps:58),
  SessionEntry(pos:13, driver:'Yuki Tsunoda',       team:'Racing Bulls',    time:'+102.000',    laps:58),
  SessionEntry(pos:14, driver:'Isack Hadjar',       team:'Racing Bulls',    time:'+109.333',    laps:58),
  SessionEntry(pos:15, driver:'Lance Stroll',       team:'Aston Martin',    time:'+116.666',    laps:57),
  SessionEntry(pos:16, driver:'Nico Hülkenberg',    team:'Kick Sauber',     time:'+124.000',    laps:57),
  SessionEntry(pos:17, driver:'Esteban Ocon',       team:'Haas',            time:'+131.333',    laps:57),
  SessionEntry(pos:18, driver:'Oliver Bearman',     team:'Haas',            time:'+138.666',    laps:57),
  SessionEntry(pos:0,  driver:'Jack Doohan',        team:'Alpine',          time:'DNF',         laps:34),
  SessionEntry(pos:0,  driver:'Gabriel Bortoleto',  team:'Kick Sauber',     time:'DNF',         laps:12),
];

final List<SessionEntry> _auFP1 = [
  SessionEntry(pos:1,  driver:'Lando Norris',      team:'McLaren',         time:'1:17.123', laps:22),
  SessionEntry(pos:2,  driver:'Oscar Piastri',      team:'McLaren',         time:'1:17.345', laps:21),
  SessionEntry(pos:3,  driver:'Max Verstappen',     team:'Red Bull Racing', time:'1:17.512', laps:23),
  SessionEntry(pos:4,  driver:'Charles Leclerc',    team:'Ferrari',         time:'1:17.654', laps:20),
  SessionEntry(pos:5,  driver:'Lewis Hamilton',     team:'Ferrari',         time:'1:17.876', laps:22),
  SessionEntry(pos:6,  driver:'George Russell',     team:'Mercedes',        time:'1:18.001', laps:21),
  SessionEntry(pos:7,  driver:'Carlos Sainz',       team:'Williams',        time:'1:18.123', laps:20),
  SessionEntry(pos:8,  driver:'Kimi Antonelli',     team:'Mercedes',        time:'1:18.256', laps:19),
  SessionEntry(pos:9,  driver:'Fernando Alonso',    team:'Aston Martin',    time:'1:18.412', laps:21),
  SessionEntry(pos:10, driver:'Liam Lawson',        team:'Red Bull Racing', time:'1:18.567', laps:22),
  SessionEntry(pos:11, driver:'Pierre Gasly',       team:'Alpine',          time:'1:18.712', laps:20),
  SessionEntry(pos:12, driver:'Alex Albon',         team:'Williams',        time:'1:18.901', laps:21),
  SessionEntry(pos:13, driver:'Yuki Tsunoda',       team:'Racing Bulls',    time:'1:19.045', laps:19),
  SessionEntry(pos:14, driver:'Isack Hadjar',       team:'Racing Bulls',    time:'1:19.188', laps:20),
  SessionEntry(pos:15, driver:'Lance Stroll',       team:'Aston Martin',    time:'1:19.334', laps:18),
  SessionEntry(pos:16, driver:'Nico Hülkenberg',    team:'Kick Sauber',     time:'1:19.512', laps:19),
  SessionEntry(pos:17, driver:'Esteban Ocon',       team:'Haas',            time:'1:19.678', laps:20),
  SessionEntry(pos:18, driver:'Jack Doohan',        team:'Alpine',          time:'1:19.801', laps:18),
  SessionEntry(pos:19, driver:'Oliver Bearman',     team:'Haas',            time:'1:19.945', laps:19),
  SessionEntry(pos:20, driver:'Gabriel Bortoleto',  team:'Kick Sauber',     time:'1:20.112', laps:17),
];

final List<SessionEntry> _auFP2 = [
  SessionEntry(pos:1,  driver:'Oscar Piastri',      team:'McLaren',         time:'1:16.889', laps:24),
  SessionEntry(pos:2,  driver:'Lando Norris',       team:'McLaren',         time:'1:16.934', laps:23),
  SessionEntry(pos:3,  driver:'Max Verstappen',     team:'Red Bull Racing', time:'1:17.102', laps:25),
  SessionEntry(pos:4,  driver:'Lewis Hamilton',     team:'Ferrari',         time:'1:17.289', laps:22),
  SessionEntry(pos:5,  driver:'Charles Leclerc',    team:'Ferrari',         time:'1:17.401', laps:21),
  SessionEntry(pos:6,  driver:'George Russell',     team:'Mercedes',        time:'1:17.556', laps:23),
  SessionEntry(pos:7,  driver:'Kimi Antonelli',     team:'Mercedes',        time:'1:17.712', laps:22),
  SessionEntry(pos:8,  driver:'Carlos Sainz',       team:'Williams',        time:'1:17.878', laps:20),
  SessionEntry(pos:9,  driver:'Fernando Alonso',    team:'Aston Martin',    time:'1:18.001', laps:21),
  SessionEntry(pos:10, driver:'Liam Lawson',        team:'Red Bull Racing', time:'1:18.145', laps:24),
  SessionEntry(pos:11, driver:'Alex Albon',         team:'Williams',        time:'1:18.312', laps:20),
  SessionEntry(pos:12, driver:'Pierre Gasly',       team:'Alpine',          time:'1:18.467', laps:21),
  SessionEntry(pos:13, driver:'Isack Hadjar',       team:'Racing Bulls',    time:'1:18.623', laps:19),
  SessionEntry(pos:14, driver:'Yuki Tsunoda',       team:'Racing Bulls',    time:'1:18.789', laps:20),
  SessionEntry(pos:15, driver:'Lance Stroll',       team:'Aston Martin',    time:'1:18.934', laps:18),
  SessionEntry(pos:16, driver:'Jack Doohan',        team:'Alpine',          time:'1:19.101', laps:19),
  SessionEntry(pos:17, driver:'Nico Hülkenberg',    team:'Kick Sauber',     time:'1:19.256', laps:20),
  SessionEntry(pos:18, driver:'Esteban Ocon',       team:'Haas',            time:'1:19.412', laps:18),
  SessionEntry(pos:19, driver:'Gabriel Bortoleto',  team:'Kick Sauber',     time:'1:19.578', laps:17),
  SessionEntry(pos:20, driver:'Oliver Bearman',     team:'Haas',            time:'1:19.734', laps:19),
];

final List<SessionEntry> _auFP3 = [
  SessionEntry(pos:1,  driver:'Lando Norris',      team:'McLaren',         time:'1:16.501', laps:20),
  SessionEntry(pos:2,  driver:'Max Verstappen',    team:'Red Bull Racing', time:'1:16.634', laps:21),
  SessionEntry(pos:3,  driver:'Oscar Piastri',     team:'McLaren',         time:'1:16.789', laps:19),
  SessionEntry(pos:4,  driver:'Charles Leclerc',   team:'Ferrari',         time:'1:16.934', laps:18),
  SessionEntry(pos:5,  driver:'Lewis Hamilton',    team:'Ferrari',         time:'1:17.112', laps:20),
  SessionEntry(pos:6,  driver:'George Russell',    team:'Mercedes',        time:'1:17.289', laps:19),
  SessionEntry(pos:7,  driver:'Carlos Sainz',      team:'Williams',        time:'1:17.445', laps:18),
  SessionEntry(pos:8,  driver:'Kimi Antonelli',    team:'Mercedes',        time:'1:17.601', laps:19),
  SessionEntry(pos:9,  driver:'Fernando Alonso',   team:'Aston Martin',    time:'1:17.756', laps:17),
  SessionEntry(pos:10, driver:'Liam Lawson',       team:'Red Bull Racing', time:'1:17.912', laps:20),
  SessionEntry(pos:11, driver:'Pierre Gasly',      team:'Alpine',          time:'1:18.067', laps:18),
  SessionEntry(pos:12, driver:'Alex Albon',        team:'Williams',        time:'1:18.234', laps:19),
  SessionEntry(pos:13, driver:'Yuki Tsunoda',      team:'Racing Bulls',    time:'1:18.389', laps:17),
  SessionEntry(pos:14, driver:'Isack Hadjar',      team:'Racing Bulls',    time:'1:18.545', laps:18),
  SessionEntry(pos:15, driver:'Lance Stroll',      team:'Aston Martin',    time:'1:18.712', laps:16),
  SessionEntry(pos:16, driver:'Nico Hülkenberg',   team:'Kick Sauber',     time:'1:18.867', laps:17),
  SessionEntry(pos:17, driver:'Jack Doohan',       team:'Alpine',          time:'1:19.023', laps:18),
  SessionEntry(pos:18, driver:'Esteban Ocon',      team:'Haas',            time:'1:19.189', laps:16),
  SessionEntry(pos:19, driver:'Gabriel Bortoleto', team:'Kick Sauber',     time:'1:19.334', laps:15),
  SessionEntry(pos:20, driver:'Oliver Bearman',    team:'Haas',            time:'1:19.501', laps:17),
];

final List<SessionEntry> _auQual = [
  SessionEntry(pos:1,  driver:'Lando Norris',      team:'McLaren',         time:'1:15.234', laps:12),
  SessionEntry(pos:2,  driver:'Max Verstappen',    team:'Red Bull Racing', time:'1:15.389', laps:11),
  SessionEntry(pos:3,  driver:'Oscar Piastri',     team:'McLaren',         time:'1:15.512', laps:12),
  SessionEntry(pos:4,  driver:'Charles Leclerc',   team:'Ferrari',         time:'1:15.678', laps:11),
  SessionEntry(pos:5,  driver:'Lewis Hamilton',    team:'Ferrari',         time:'1:15.845', laps:10),
  SessionEntry(pos:6,  driver:'George Russell',    team:'Mercedes',        time:'1:16.001', laps:11),
  SessionEntry(pos:7,  driver:'Carlos Sainz',      team:'Williams',        time:'1:16.167', laps:10),
  SessionEntry(pos:8,  driver:'Kimi Antonelli',    team:'Mercedes',        time:'1:16.334', laps:11),
  SessionEntry(pos:9,  driver:'Fernando Alonso',   team:'Aston Martin',    time:'1:16.489', laps:10),
  SessionEntry(pos:10, driver:'Liam Lawson',       team:'Red Bull Racing', time:'1:16.645', laps:11),
  SessionEntry(pos:11, driver:'Alex Albon',        team:'Williams',        time:'1:16.834', laps:8),
  SessionEntry(pos:12, driver:'Pierre Gasly',      team:'Alpine',          time:'1:16.978', laps:7),
  SessionEntry(pos:13, driver:'Yuki Tsunoda',      team:'Racing Bulls',    time:'1:17.134', laps:8),
  SessionEntry(pos:14, driver:'Isack Hadjar',      team:'Racing Bulls',    time:'1:17.289', laps:7),
  SessionEntry(pos:15, driver:'Lance Stroll',      team:'Aston Martin',    time:'1:17.445', laps:6),
  SessionEntry(pos:16, driver:'Nico Hülkenberg',   team:'Kick Sauber',     time:'1:17.634', laps:4),
  SessionEntry(pos:17, driver:'Jack Doohan',       team:'Alpine',          time:'1:17.801', laps:4),
  SessionEntry(pos:18, driver:'Esteban Ocon',      team:'Haas',            time:'1:17.956', laps:5),
  SessionEntry(pos:19, driver:'Gabriel Bortoleto', team:'Kick Sauber',     time:'1:18.123', laps:4),
  SessionEntry(pos:20, driver:'Oliver Bearman',    team:'Haas',            time:'1:18.289', laps:3),
];

// Grid = same order as qualifying but labelled as starting grid
final List<SessionEntry> _auGrid = _auQual.map((e) =>
    SessionEntry(pos:e.pos, driver:e.driver, team:e.team, time:e.time, laps:0)
).toList();

// Helper: stub sessions for upcoming races (no data yet)
List<SessionEntry> _noData() => [];

final List<RaceResult> allResults = [
  RaceResult(
    round: 1, code: 'AU', name: 'Australian Grand Prix',
    circuit: 'Albert Park Circuit', dates: 'Mar 13–16',
    hasSprint: false,
    race: _auRace, fp1: _auFP1, fp2: _auFP2, fp3: _auFP3,
    qualifying: _auQual, grid: _auGrid,
  ),
  RaceResult(round:2,  code:'CN', name:'Chinese Grand Prix',        circuit:'Shanghai International Circuit',     dates:'Mar 20–23',    hasSprint:true,  race:_noData(), fp1:_noData(), fp2:_noData(), qualifying:_noData(), grid:_noData()),
  RaceResult(round:3,  code:'JP', name:'Japanese Grand Prix',       circuit:'Suzuka International Racing Course', dates:'Mar 27–30',    hasSprint:false, race:_noData(), fp1:_noData(), fp2:_noData(), fp3:_noData(), qualifying:_noData(), grid:_noData()),
  RaceResult(round:4,  code:'BH', name:'Bahrain Grand Prix',        circuit:'Bahrain International Circuit',      dates:'Apr 10–13',    hasSprint:false, race:_noData(), fp1:_noData(), fp2:_noData(), fp3:_noData(), qualifying:_noData(), grid:_noData()),
  RaceResult(round:5,  code:'SA', name:'Saudi Arabian Grand Prix',  circuit:'Jeddah Corniche Circuit',            dates:'Apr 17–20',    hasSprint:false, race:_noData(), fp1:_noData(), fp2:_noData(), fp3:_noData(), qualifying:_noData(), grid:_noData()),
  RaceResult(round:6,  code:'US', name:'Miami Grand Prix',          circuit:'Miami International Autodrome',      dates:'May 1–4',      hasSprint:true,  race:_noData(), fp1:_noData(), fp2:_noData(), qualifying:_noData(), grid:_noData()),
  RaceResult(round:7,  code:'CA', name:'Canadian Grand Prix',       circuit:'Circuit Gilles Villeneuve',          dates:'May 22–25',    hasSprint:true,  race:_noData(), fp1:_noData(), fp2:_noData(), qualifying:_noData(), grid:_noData()),
  RaceResult(round:8,  code:'MC', name:'Monaco Grand Prix',         circuit:'Circuit de Monaco',                  dates:'May 28–31',    hasSprint:false, race:_noData(), fp1:_noData(), fp2:_noData(), fp3:_noData(), qualifying:_noData(), grid:_noData()),
  RaceResult(round:9,  code:'ES', name:'Spanish Grand Prix',        circuit:'Circuit de Barcelona-Catalunya',     dates:'Jun 5–8',      hasSprint:false, race:_noData(), fp1:_noData(), fp2:_noData(), fp3:_noData(), qualifying:_noData(), grid:_noData()),
  RaceResult(round:10, code:'AT', name:'Austrian Grand Prix',       circuit:'Red Bull Ring',                      dates:'Jun 19–22',    hasSprint:false, race:_noData(), fp1:_noData(), fp2:_noData(), fp3:_noData(), qualifying:_noData(), grid:_noData()),
  RaceResult(round:11, code:'GB', name:'British Grand Prix',        circuit:'Silverstone Circuit',                dates:'Jul 3–6',      hasSprint:true,  race:_noData(), fp1:_noData(), fp2:_noData(), qualifying:_noData(), grid:_noData()),
  RaceResult(round:12, code:'BE', name:'Belgian Grand Prix',        circuit:'Circuit de Spa-Francorchamps',       dates:'Jul 17–20',    hasSprint:false, race:_noData(), fp1:_noData(), fp2:_noData(), fp3:_noData(), qualifying:_noData(), grid:_noData()),
  RaceResult(round:13, code:'HU', name:'Hungarian Grand Prix',      circuit:'Hungaroring',                        dates:'Jul 31–Aug 3', hasSprint:false, race:_noData(), fp1:_noData(), fp2:_noData(), fp3:_noData(), qualifying:_noData(), grid:_noData()),
  RaceResult(round:14, code:'NL', name:'Dutch Grand Prix',          circuit:'Circuit Zandvoort',                  dates:'Aug 28–31',    hasSprint:true,  race:_noData(), fp1:_noData(), fp2:_noData(), qualifying:_noData(), grid:_noData()),
  RaceResult(round:15, code:'IT', name:'Italian Grand Prix',        circuit:'Autodromo Nazionale Monza',          dates:'Sep 4–7',      hasSprint:false, race:_noData(), fp1:_noData(), fp2:_noData(), fp3:_noData(), qualifying:_noData(), grid:_noData()),
  RaceResult(round:16, code:'ES', name:'Madrid Grand Prix',         circuit:'IFEMA Madrid Circuit',               dates:'Sep 11–14',    hasSprint:false, race:_noData(), fp1:_noData(), fp2:_noData(), fp3:_noData(), qualifying:_noData(), grid:_noData()),
  RaceResult(round:17, code:'AZ', name:'Azerbaijan Grand Prix',     circuit:'Baku City Circuit',                  dates:'Sep 25–28',    hasSprint:false, race:_noData(), fp1:_noData(), fp2:_noData(), fp3:_noData(), qualifying:_noData(), grid:_noData()),
  RaceResult(round:18, code:'SG', name:'Singapore Grand Prix',      circuit:'Marina Bay Street Circuit',          dates:'Oct 2–5',      hasSprint:true,  race:_noData(), fp1:_noData(), fp2:_noData(), qualifying:_noData(), grid:_noData()),
  RaceResult(round:19, code:'US', name:'United States Grand Prix',  circuit:'Circuit of the Americas',            dates:'Oct 23–26',    hasSprint:false, race:_noData(), fp1:_noData(), fp2:_noData(), fp3:_noData(), qualifying:_noData(), grid:_noData()),
  RaceResult(round:20, code:'MX', name:'Mexican Grand Prix',        circuit:'Autódromo Hermanos Rodríguez',       dates:'Oct 30–Nov 2', hasSprint:false, race:_noData(), fp1:_noData(), fp2:_noData(), fp3:_noData(), qualifying:_noData(), grid:_noData()),
  RaceResult(round:21, code:'BR', name:'São Paulo Grand Prix',      circuit:'Autódromo José Carlos Pace',         dates:'Nov 6–9',      hasSprint:false, race:_noData(), fp1:_noData(), fp2:_noData(), fp3:_noData(), qualifying:_noData(), grid:_noData()),
  RaceResult(round:22, code:'LV', name:'Las Vegas Grand Prix',      circuit:'Las Vegas Strip Circuit',            dates:'Nov 19–22',    hasSprint:false, race:_noData(), fp1:_noData(), fp2:_noData(), fp3:_noData(), qualifying:_noData(), grid:_noData()),
  RaceResult(round:23, code:'QA', name:'Qatar Grand Prix',          circuit:'Lusail International Circuit',       dates:'Nov 27–30',    hasSprint:false, race:_noData(), fp1:_noData(), fp2:_noData(), fp3:_noData(), qualifying:_noData(), grid:_noData()),
  RaceResult(round:24, code:'AE', name:'Abu Dhabi Grand Prix',      circuit:'Yas Marina Circuit',                 dates:'Dec 4–7',      hasSprint:false, race:_noData(), fp1:_noData(), fp2:_noData(), fp3:_noData(), qualifying:_noData(), grid:_noData()),
];

// ═══════════════════════════════════════════════════════════
//  SHARED APPBAR + DRAWER  (same as schedule screen)
// ═══════════════════════════════════════════════════════════

class _F1AppBar extends StatelessWidget implements PreferredSizeWidget {
  final Widget? leading;
  const _F1AppBar({this.leading});

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: _kBg,
      elevation: 0,
      leading: leading,
      title: GestureDetector(
        onTap: () => Navigator.pushNamedAndRemoveUntil(
            context, '/dashboard', (r) => false),
        child: Image.asset('assets/images/f1logos.png', height: 40),
      ),
      centerTitle: true,
      actions: [
        PopupMenuButton<String>(
          icon: const CircleAvatar(
            radius: 18,
            backgroundColor: _kRed,
            child: Icon(Icons.person, color: Colors.white, size: 22),
          ),
          offset: const Offset(0, 60),
          color: _kCard,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          onSelected: (value) {
            switch (value) {
              case 'View Profile':
                Navigator.push(context, MaterialPageRoute(builder: (_) => const ProfileViewScreen())); break;
              case 'Edit Profile':
                Navigator.push(context, MaterialPageRoute(builder: (_) => const EditProfileScreen())); break;
              case 'Settings':
                Navigator.push(context, MaterialPageRoute(builder: (_) => const SettingsScreen())); break;
              case 'Sign Out':
                ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
                  content: Text('Signed out successfully'),
                  backgroundColor: Colors.redAccent,
                ));
                Navigator.pushReplacementNamed(context, '/login');
                break;
            }
          },
          itemBuilder: (_) => [
            const PopupMenuItem<String>(
              enabled: false,
              child: Padding(
                padding: EdgeInsets.symmetric(vertical: 8),
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text('zy', style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
                  SizedBox(height: 4),
                  Text('zy@test.com', style: TextStyle(color: Colors.white70, fontSize: 13)),
                ]),
              ),
            ),
            const PopupMenuDivider(),
            PopupMenuItem<String>(value:'View Profile', child: ListTile(leading: const Icon(Icons.visibility, color: Colors.red), title: const Text('View Profile', style: TextStyle(color: Colors.red)))),
            PopupMenuItem<String>(value:'Edit Profile', child: ListTile(leading: const Icon(Icons.edit, color: Colors.red),       title: const Text('Edit Profile', style: TextStyle(color: Colors.red)))),
            PopupMenuItem<String>(value:'Settings',     child: ListTile(leading: const Icon(Icons.settings, color: Colors.red),   title: const Text('Settings',     style: TextStyle(color: Colors.red)))),
            const PopupMenuDivider(),
            PopupMenuItem<String>(value:'Sign Out', child: ListTile(leading: const Icon(Icons.logout, color: _kRed), title: const Text('Sign Out', style: TextStyle(color: _kRed, fontWeight: FontWeight.bold)))),
          ],
        ),
        const SizedBox(width: 8),
      ],
    );
  }
}

Widget _buildDrawer(BuildContext context) {
  return Drawer(
    backgroundColor: _kBg,
    width: MediaQuery.of(context).size.width * 0.78,
    child: Column(children: [
      Container(
        width: double.infinity,
        padding: const EdgeInsets.fromLTRB(20, 60, 20, 24),
        decoration: const BoxDecoration(
          gradient: LinearGradient(colors: [_kRed, Color(0xFF8B0000)],
              begin: Alignment.topLeft, end: Alignment.bottomRight),
        ),
        child: const Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text('zy', style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold)),
          SizedBox(height: 4),
          Text('zy@test.com', style: TextStyle(color: Colors.white70, fontSize: 14)),
        ]),
      ),
      Expanded(
        child: ListView(padding: EdgeInsets.zero, children: [
          ListTile(leading: const Icon(Icons.calendar_today, color: Colors.red), title: const Text('Schedule', style: TextStyle(color: Colors.white)),
              onTap: () { Navigator.pop(context); Navigator.pushNamed(context, '/schedule'); }),
          ListTile(leading: const Icon(Icons.emoji_events, color: Colors.red),   title: const Text('Results',  style: TextStyle(color: Colors.white)),
              onTap: () { Navigator.pop(context); Navigator.pushNamed(context, '/results'); }),
          ListTile(leading: const Icon(Icons.people, color: Colors.red),         title: const Text('Drivers',  style: TextStyle(color: Colors.white)),
              onTap: () { Navigator.pop(context); Navigator.pushNamed(context, '/drivers'); }),
          ListTile(leading: const Icon(Icons.groups, color: Colors.red),         title: const Text('Teams',    style: TextStyle(color: Colors.white)),
              onTap: () { Navigator.pop(context); Navigator.pushNamed(context, '/teams'); }),
          ListTile(leading: const Icon(Icons.emoji_events, color: Colors.yellow),title: const Text('Championship Prediction', style: TextStyle(color: Colors.yellow)),
              onTap: () => Navigator.pop(context)),
        ]),
      ),
      Container(
        padding: const EdgeInsets.all(20),
        color: _kCard,
        child: const Row(mainAxisAlignment: MainAxisAlignment.spaceAround, children: [
          _StatChip(number:'24', label:'Races',    icon: Icons.event),
          _StatChip(number:'1',  label:'Completed',icon: Icons.flag),
          _StatChip(number:'10', label:'Teams',    icon: Icons.group),
        ]),
      ),
    ]),
  );
}

class _StatChip extends StatelessWidget {
  final String number, label;
  final IconData icon;
  const _StatChip({required this.number, required this.label, required this.icon});
  @override
  Widget build(BuildContext context) => Column(children: [
    Icon(icon, color: Colors.red),
    Text(number, style: const TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold)),
    Text(label,  style: const TextStyle(color: Colors.white70, fontSize: 11)),
  ]);
}

// ═══════════════════════════════════════════════════════════
//  RESULTS LIST SCREEN
// ═══════════════════════════════════════════════════════════

class ResultsScreen extends StatelessWidget {
  const ResultsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _kBg,
      appBar: _F1AppBar(
        leading: Builder(builder: (ctx) => IconButton(
          icon: const Icon(Icons.menu, color: Colors.white, size: 28),
          onPressed: () => Scaffold.of(ctx).openDrawer(),
        )),
      ),
      drawer: _buildDrawer(context),
      body: DefaultTabController(
        length: 3,
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          // ── Header ──
          const Padding(
            padding: EdgeInsets.fromLTRB(16, 16, 16, 0),
            child: Row(children: [
              Icon(Icons.bar_chart, color: _kRed, size: 26),
              SizedBox(width: 10),
              Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text('2026 Results',
                    style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold)),
                Text('Formula 1 World Championship',
                    style: TextStyle(color: Colors.white54, fontSize: 13)),
              ]),
            ]),
          ),
          const SizedBox(height: 12),
          // ── Tabs ──
          const TabBar(
            labelColor: _kRed,
            unselectedLabelColor: Colors.white54,
            indicatorColor: _kRed,
            tabs: [
              Tab(icon: Icon(Icons.bar_chart,   size: 18), text: 'Race Results'),
              Tab(icon: Icon(Icons.sports_motorsports, size: 18), text: 'Drivers'),
              Tab(icon: Icon(Icons.shield,      size: 18), text: 'Teams'),
            ],
          ),
          Expanded(
            child: TabBarView(children: [
              _RaceResultsTab(),
              _DriversTab(),
              _TeamsTab(),
            ]),
          ),
        ]),
      ),
    );
  }
}

// ── Tab 1: Race Results list ──────────────────────────────

class _RaceResultsTab extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      itemCount: allResults.length,
      itemBuilder: (context, i) {
        final r = allResults[i];
        final bool hasData = r.race.isNotEmpty;
        return GestureDetector(
          onTap: () => Navigator.push(context,
              MaterialPageRoute(builder: (_) => RaceResultDetailScreen(result: r))),
          child: Container(
            margin: const EdgeInsets.only(bottom: 8),
            decoration: BoxDecoration(
              color: _kCard,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
              child: Row(children: [
                SizedBox(
                  width: 36,
                  child: Text(r.code,
                      style: const TextStyle(color: Colors.white, fontSize: 15,
                          fontWeight: FontWeight.bold)),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Text('Round ${r.round}',
                        style: const TextStyle(color: _kRed, fontSize: 11,
                            fontWeight: FontWeight.bold, letterSpacing: 0.8)),
                    Text(r.name,
                        style: const TextStyle(color: Colors.white, fontSize: 15,
                            fontWeight: FontWeight.bold)),
                    Text(r.dates,
                        style: const TextStyle(color: Colors.white54, fontSize: 12)),
                  ]),
                ),
                if (hasData)
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: _kRed.withValues(alpha: 0.15),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const Text('Results',
                        style: TextStyle(color: _kRed, fontSize: 11,
                            fontWeight: FontWeight.bold)),
                  ),
                const SizedBox(width: 6),
                const Icon(Icons.chevron_right, color: Colors.white38, size: 20),
              ]),
            ),
          ),
        );
      },
    );
  }
}

// ── Tab 2: Driver Standings ───────────────────────────────

class _DriversTab extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.all(12),
      itemCount: kDriverStandings.length + 1,
      itemBuilder: (context, i) {
        if (i == 0) {
          return const Padding(
            padding: EdgeInsets.symmetric(vertical: 8, horizontal: 4),
            child: Row(children: [
              SizedBox(width: 40, child: Text('Pos', style: TextStyle(color: Colors.white38, fontSize: 12))),
              SizedBox(width: 14),
              Expanded(child: Text('Driver', style: TextStyle(color: Colors.white38, fontSize: 12))),
              SizedBox(width: 120, child: Text('Team', style: TextStyle(color: Colors.white38, fontSize: 12))),
              SizedBox(width: 40, child: Text('Pts', style: TextStyle(color: Colors.white38, fontSize: 12), textAlign: TextAlign.right)),
            ]),
          );
        }
        final d = kDriverStandings[i - 1];
        final pos = d['pos'] as int;
        final teamCol = _teamColor(d['team'] as String);
        return Container(
          margin: const EdgeInsets.only(bottom: 2),
          decoration: BoxDecoration(
            color: _kCard,
            borderRadius: BorderRadius.circular(8),
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 12),
            child: Row(children: [
              SizedBox(
                width: 40,
                child: Text('$pos',
                    style: TextStyle(
                      color: pos <= 3 ? _kRed : Colors.white54,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    )),
              ),
              Container(width: 3, height: 32, color: teamCol,
                  margin: const EdgeInsets.only(right: 10)),
              Expanded(
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text(d['name'] as String,
                      style: const TextStyle(color: Colors.white, fontSize: 14,
                          fontWeight: FontWeight.w600)),
                  Text(d['nat'] as String,
                      style: const TextStyle(color: Colors.white38, fontSize: 11)),
                ]),
              ),
              SizedBox(
                width: 120,
                child: Text(d['team'] as String,
                    style: const TextStyle(color: Colors.white54, fontSize: 13)),
              ),
              SizedBox(
                width: 40,
                child: Text('${d['pts']}',
                    textAlign: TextAlign.right,
                    style: const TextStyle(color: Colors.white, fontSize: 15,
                        fontWeight: FontWeight.bold)),
              ),
            ]),
          ),
        );
      },
    );
  }
}

// ── Tab 3: Constructor Standings ─────────────────────────

class _TeamsTab extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.all(12),
      itemCount: kConstructorStandings.length + 1,
      itemBuilder: (context, i) {
        if (i == 0) {
          return const Padding(
            padding: EdgeInsets.symmetric(vertical: 8, horizontal: 4),
            child: Row(children: [
              SizedBox(width: 40, child: Text('Pos',  style: TextStyle(color: Colors.white38, fontSize: 12))),
              Expanded(         child: Text('Team',  style: TextStyle(color: Colors.white38, fontSize: 12))),
              SizedBox(width: 60, child: Text('Wins', style: TextStyle(color: Colors.white38, fontSize: 12), textAlign: TextAlign.center)),
              SizedBox(width: 50, child: Text('Pts',  style: TextStyle(color: Colors.white38, fontSize: 12), textAlign: TextAlign.right)),
            ]),
          );
        }
        final c = kConstructorStandings[i - 1];
        final pos = c['pos'] as int;
        final col = c['color'] as Color;
        return Container(
          margin: const EdgeInsets.only(bottom: 2),
          decoration: BoxDecoration(color: _kCard, borderRadius: BorderRadius.circular(8)),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 14),
            child: Row(children: [
              SizedBox(
                width: 40,
                child: Text('$pos',
                    style: TextStyle(
                      color: pos <= 3 ? _kRed : Colors.white54,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    )),
              ),
              Row(children: [
                CircleAvatar(radius: 6, backgroundColor: col),
                const SizedBox(width: 10),
                Text(c['team'] as String,
                    style: const TextStyle(color: Colors.white, fontSize: 14,
                        fontWeight: FontWeight.w600)),
              ]),
              const Spacer(),
              SizedBox(
                width: 60,
                child: Text('${c['wins']}',
                    textAlign: TextAlign.center,
                    style: const TextStyle(color: Colors.white70, fontSize: 14)),
              ),
              SizedBox(
                width: 50,
                child: Text('${c['pts']}',
                    textAlign: TextAlign.right,
                    style: const TextStyle(color: Colors.white, fontSize: 15,
                        fontWeight: FontWeight.bold)),
              ),
            ]),
          ),
        );
      },
    );
  }
}

// ═══════════════════════════════════════════════════════════
//  RACE RESULT DETAIL SCREEN
// ═══════════════════════════════════════════════════════════

class RaceResultDetailScreen extends StatelessWidget {
  final RaceResult result;
  const RaceResultDetailScreen({super.key, required this.result});

  @override
  Widget build(BuildContext context) {
    // Build tab list dynamically based on sprint or normal weekend
    final List<_SessionTab> tabs = [
      _SessionTab(label: 'Race',       data: result.race),
      _SessionTab(label: 'FP1',        data: result.fp1),
      _SessionTab(label: 'FP2',        data: result.fp2),
      if (!result.hasSprint && result.fp3 != null)
        _SessionTab(label: 'FP3',      data: result.fp3!),
      if (result.hasSprint && result.sprintQual != null)
        _SessionTab(label: 'Sprint Q', data: result.sprintQual!),
      if (result.hasSprint && result.sprintRace != null)
        _SessionTab(label: 'Sprint',   data: result.sprintRace!),
      _SessionTab(label: 'Qualifying', data: result.qualifying),
      _SessionTab(label: 'Grid',       data: result.grid),
    ];

    return DefaultTabController(
      length: tabs.length,
      child: Scaffold(
        backgroundColor: _kBg,
        appBar: _F1AppBar(
          leading: IconButton(
            icon: const Icon(Icons.arrow_back, color: Colors.white),
            onPressed: () => Navigator.pop(context),
          ),
        ),
        drawer: _buildDrawer(context),
        body: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          // Header
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
            child: Row(crossAxisAlignment: CrossAxisAlignment.center, children: [
              Text(result.code,
                  style: const TextStyle(color: Colors.white, fontSize: 46,
                      fontWeight: FontWeight.w900, letterSpacing: 2)),
              const SizedBox(width: 14),
              Expanded(
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text('ROUND ${result.round} · 2026',
                      style: const TextStyle(color: _kRed, fontSize: 11,
                          fontWeight: FontWeight.bold, letterSpacing: 1.2)),
                  const SizedBox(height: 2),
                  Text(result.name,
                      style: const TextStyle(color: Colors.white, fontSize: 18,
                          fontWeight: FontWeight.bold)),
                  Text('${result.dates} · ${result.circuit}',
                      style: const TextStyle(color: Colors.white54, fontSize: 12)),
                ]),
              ),
            ]),
          ),
          // Session tabs
          TabBar(
            isScrollable: true,
            labelColor: _kRed,
            unselectedLabelColor: Colors.white54,
            indicatorColor: _kRed,
            tabAlignment: TabAlignment.start,
            tabs: tabs.map((t) => Tab(text: t.label)).toList(),
          ),
          Expanded(
            child: TabBarView(
              children: tabs.map((t) => _SessionResultTable(
                entries: t.data,
                isRace: t.label == 'Race',
                isQualOrFP: t.label != 'Race' && t.label != 'Grid' && t.label != 'Sprint',
              )).toList(),
            ),
          ),
        ]),
      ),
    );
  }
}

class _SessionTab {
  final String label;
  final List<SessionEntry> data;
  const _SessionTab({required this.label, required this.data});
}

// ── Session result table ──────────────────────────────────

class _SessionResultTable extends StatelessWidget {
  final List<SessionEntry> entries;
  final bool isRace;
  final bool isQualOrFP;

  const _SessionResultTable({
    required this.entries,
    this.isRace = false,
    this.isQualOrFP = false,
  });

  @override
  Widget build(BuildContext context) {
    if (entries.isEmpty) {
      return const Center(
        child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
          Icon(Icons.hourglass_empty, color: Colors.white24, size: 48),
          SizedBox(height: 12),
          Text('Results not yet available',
              style: TextStyle(color: Colors.white38, fontSize: 15)),
        ]),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.all(12),
      itemCount: entries.length + 1,
      itemBuilder: (context, i) {
        // Header row
        if (i == 0) {
          return Padding(
            padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 4),
            child: Row(children: [
              const SizedBox(width: 44, child: Text('Pos',  style: TextStyle(color: Colors.white38, fontSize: 12))),
              const Expanded(child:       Text('Driver',style: TextStyle(color: Colors.white38, fontSize: 12))),
              SizedBox(width: isRace ? 90 : 90,
                  child: Text(isRace ? 'Time/Gap' : 'Time',
                      style: const TextStyle(color: Colors.white38, fontSize: 12))),
              const SizedBox(width: 46, child: Text('Laps', style: TextStyle(color: Colors.white38, fontSize: 12), textAlign: TextAlign.center)),
              if (isRace)
                const SizedBox(width: 36, child: Text('Pts', style: TextStyle(color: Colors.white38, fontSize: 12), textAlign: TextAlign.right)),
            ]),
          );
        }

        final e = entries[i - 1];
        final bool isDNF = e.pos == 0;
        final teamCol = _teamColor(e.team);

        return Container(
          margin: const EdgeInsets.only(bottom: 2),
          decoration: BoxDecoration(
            color: _kCard,
            borderRadius: BorderRadius.circular(8),
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 10),
            child: Row(children: [
              // Position
              SizedBox(
                width: 44,
                child: Text(isDNF ? 'DNF' : '${e.pos}',
                    style: TextStyle(
                      color: isDNF ? Colors.white38
                          : e.pos <= 3 ? _kRed
                          : Colors.white70,
                      fontSize: 15,
                      fontWeight: FontWeight.bold,
                    )),
              ),
              // Team color bar + driver info
              Container(width: 3, height: 30, color: teamCol,
                  margin: const EdgeInsets.only(right: 8)),
              Expanded(
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Row(children: [
                    GestureDetector(
                      onTap: () {
                        final driver = kAllDrivers.firstWhere(
                              (d) => d.name == e.driver,
                          orElse: () => kAllDrivers.first,
                        );
                        Navigator.push(context, MaterialPageRoute(
                          builder: (_) => DriverDetailScreen(driver: driver),
                        ));
                      },
                      child: Text(e.driver,
                          style: const TextStyle(color: Colors.white, fontSize: 13,
                              fontWeight: FontWeight.w600,
                              decoration: TextDecoration.underline,
                              decorationColor: Colors.white38)),
                    ),
                    if (e.fastestLap) ...[
                      const SizedBox(width: 6),
                      const Icon(Icons.bolt, color: Colors.purple, size: 14),
                      const Text('FL', style: TextStyle(color: Colors.purple,
                          fontSize: 11, fontWeight: FontWeight.bold)),
                    ],
                  ]),
                  Text(e.team,
                      style: TextStyle(color: teamCol, fontSize: 11)),
                ]),
              ),
              // Time
              SizedBox(
                width: 90,
                child: Text(e.time,
                    style: TextStyle(
                      color: isDNF ? Colors.white38 : Colors.white70,
                      fontSize: 12,
                    )),
              ),
              // Laps
              SizedBox(
                width: 46,
                child: Text('${e.laps}',
                    textAlign: TextAlign.center,
                    style: const TextStyle(color: Colors.white54, fontSize: 13)),
              ),
              // Points (race only)
              if (isRace)
                SizedBox(
                  width: 36,
                  child: Text(e.pts > 0 ? '${e.pts}' : '—',
                      textAlign: TextAlign.right,
                      style: TextStyle(
                        color: e.pts > 0 ? _kRed : Colors.white24,
                        fontSize: 13,
                        fontWeight: FontWeight.bold,
                      )),
                ),
            ]),
          ),
        );
      },
    );
  }
}