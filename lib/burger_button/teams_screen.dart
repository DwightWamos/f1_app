import 'package:flutter/material.dart';
import '../profile_button/profile_view_screen.dart';
import '../profile_button/edit_profile_screen.dart';
import '../profile_button/settings_screen.dart';
import 'drivers_screen.dart';

// ═══════════════════════════════════════════════════════════
//  COLORS & HELPERS
// ═══════════════════════════════════════════════════════════

const Color _kRed  = Color(0xFFE10600);
const Color _kBg   = Color(0xFF0F0F0F);
const Color _kCard = Color(0xFF1C1C1E);

Color _tc(String team) {
  switch (team.toLowerCase()) {
    case 'mclaren':         return const Color(0xFFFF8000);
    case 'red bull racing': return const Color(0xFF3671C6);
    case 'ferrari':         return const Color(0xFFE8002D);
    case 'mercedes':        return const Color(0xFF27F4D2);
    case 'williams':        return const Color(0xFF64C4FF);
    case 'aston martin':    return const Color(0xFF229971);
    case 'racing bulls':    return const Color(0xFF6692FF);
    case 'alpine':          return const Color(0xFFFF87BC);
    case 'haas':            return const Color(0xFFB6BABD);
    case 'kick sauber':     return const Color(0xFF52E252);
    default:                return Colors.grey;
  }
}

// ═══════════════════════════════════════════════════════════
//  DATA MODELS
// ═══════════════════════════════════════════════════════════

class TeamDriverInfo {
  final String name;
  final int number;
  final String nationality;
  final String nationalityFull;
  final int age;
  final int seasonPts;
  final int seasonPos;
  final int seasonWins;
  final int seasonPodiums;

  const TeamDriverInfo({
    required this.name,
    required this.number,
    required this.nationality,
    required this.nationalityFull,
    required this.age,
    required this.seasonPts,
    required this.seasonPos,
    required this.seasonWins,
    required this.seasonPodiums,
  });
}

class TeamProfile {
  final String name;
  final String fullName;
  final String base;
  final String powerUnit;
  final String chassis;
  final String teamChief;
  final String technicalChief;
  final String reserveDriver;
  final int firstEntry;
  final String history;
  // 2026 season
  final int seasonPoints;
  final int seasonPosition;
  final int seasonWins;
  // All-time
  final int allTimeChampionships;
  final int allTimeWins;
  final int allTimePoles;
  final int allTimeFastestLaps;
  // Drivers
  final List<TeamDriverInfo> drivers;

  const TeamProfile({
    required this.name,
    required this.fullName,
    required this.base,
    required this.powerUnit,
    required this.chassis,
    required this.teamChief,
    required this.technicalChief,
    required this.reserveDriver,
    required this.firstEntry,
    required this.history,
    required this.seasonPoints,
    required this.seasonPosition,
    required this.seasonWins,
    required this.allTimeChampionships,
    required this.allTimeWins,
    required this.allTimePoles,
    required this.allTimeFastestLaps,
    required this.drivers,
  });
}

// ═══════════════════════════════════════════════════════════
//  ALL 10 TEAMS — 2026 SEASON  (alphabetical)
// ═══════════════════════════════════════════════════════════

const List<TeamProfile> kAllTeams = [

  // ── Alpine ───────────────────────────────────────────────
  TeamProfile(
    name: 'Alpine', fullName: 'BWT Alpine Formula One Team',
    base: 'Enstone, United Kingdom', powerUnit: 'Renault', chassis: 'A526',
    teamChief: 'Oliver Oakes', technicalChief: 'David Sanchez',
    reserveDriver: 'Paul Aron', firstEntry: 1977,
    history: 'Alpine F1 Team is the rebranded Renault works team. With a rich history dating back to their championship-winning days in 2005–2006, the team has been working hard to return to the front of the grid. The 2026 season sees them competing in the midfield with Gasly and Doohan as they develop their new power unit regulations car.',
    seasonPoints: 0, seasonPosition: 8, seasonWins: 0,
    allTimeChampionships: 2, allTimeWins: 35, allTimePoles: 20, allTimeFastestLaps: 15,
    drivers: [
      TeamDriverInfo(name: 'Pierre Gasly',  number: 10, nationality: 'FR', nationalityFull: 'French',     age: 30, seasonPts: 0, seasonPos: 15, seasonWins: 0, seasonPodiums: 0),
      TeamDriverInfo(name: 'Jack Doohan',   number: 7,  nationality: 'AU', nationalityFull: 'Australian', age: 23, seasonPts: 0, seasonPos: 18, seasonWins: 0, seasonPodiums: 0),
    ],
  ),

  // ── Aston Martin ─────────────────────────────────────────
  TeamProfile(
    name: 'Aston Martin', fullName: 'Aston Martin Aramco Formula One Team',
    base: 'Silverstone, United Kingdom', powerUnit: 'Honda RBPT', chassis: 'AMR26',
    teamChief: 'Andy Cowell', technicalChief: 'Enrico Cardile',
    reserveDriver: 'Felipe Drugovich', firstEntry: 1959,
    history: 'Aston Martin returned to Formula 1 as a constructor in 2021, backed by Lawrence Stroll. The team has made rapid progress with significant investment in facilities and personnel. For 2026 they switch to Honda power and are aiming to challenge at the front with an experienced driver lineup.',
    seasonPoints: 4, seasonPosition: 6, seasonWins: 0,
    allTimeChampionships: 0, allTimeWins: 0, allTimePoles: 1, allTimeFastestLaps: 2,
    drivers: [
      TeamDriverInfo(name: 'Fernando Alonso', number: 14, nationality: 'ES', nationalityFull: 'Spanish',  age: 44, seasonPts: 4, seasonPos: 8,  seasonWins: 0, seasonPodiums: 0),
      TeamDriverInfo(name: 'Lance Stroll',    number: 18, nationality: 'CA', nationalityFull: 'Canadian', age: 27, seasonPts: 0, seasonPos: 14, seasonWins: 0, seasonPodiums: 0),
    ],
  ),

  // ── Ferrari ──────────────────────────────────────────────
  TeamProfile(
    name: 'Ferrari', fullName: 'Scuderia Ferrari HP',
    base: 'Maranello, Italy', powerUnit: 'Ferrari', chassis: 'SF-26',
    teamChief: 'Frédéric Vasseur', technicalChief: 'Loic Serra',
    reserveDriver: 'Antonio Giovinazzi', firstEntry: 1950,
    history: 'Scuderia Ferrari is the most iconic team in Formula 1 history, having competed in every season since the world championship began in 1950. The Scuderia signed Lewis Hamilton for 2025, pairing him with Charles Leclerc in a star-studded lineup as they push for the constructors\' title in 2026.',
    seasonPoints: 22, seasonPosition: 2, seasonWins: 0,
    allTimeChampionships: 16, allTimeWins: 243, allTimePoles: 244, allTimeFastestLaps: 260,
    drivers: [
      TeamDriverInfo(name: 'Charles Leclerc', number: 16, nationality: 'MC', nationalityFull: 'Monégasque', age: 28, seasonPts: 12, seasonPos: 4, seasonWins: 0, seasonPodiums: 0),
      TeamDriverInfo(name: 'Lewis Hamilton',  number: 44, nationality: 'GB', nationalityFull: 'British',    age: 41, seasonPts: 10, seasonPos: 5, seasonWins: 0, seasonPodiums: 0),
    ],
  ),

  // ── Haas ─────────────────────────────────────────────────
  TeamProfile(
    name: 'Haas', fullName: 'MoneyGram Haas F1 Team',
    base: 'Kannapolis, USA', powerUnit: 'Ferrari', chassis: 'VF-26',
    teamChief: 'Ayao Komatsu', technicalChief: 'Andrea De Zordo',
    reserveDriver: 'Artem Markelov', firstEntry: 2016,
    history: 'Haas F1 Team is the only American-owned Formula 1 team on the grid. Founded by Gene Haas in 2016, the team has steadily grown and for 2026 fields experienced pairing Esteban Ocon alongside Oliver Bearman as they look to score consistent points in the midfield battle.',
    seasonPoints: 0, seasonPosition: 9, seasonWins: 0,
    allTimeChampionships: 0, allTimeWins: 0, allTimePoles: 0, allTimeFastestLaps: 2,
    drivers: [
      TeamDriverInfo(name: 'Esteban Ocon',   number: 31, nationality: 'FR', nationalityFull: 'French',  age: 29, seasonPts: 0, seasonPos: 16, seasonWins: 0, seasonPodiums: 0),
      TeamDriverInfo(name: 'Oliver Bearman', number: 87, nationality: 'GB', nationalityFull: 'British', age: 20, seasonPts: 0, seasonPos: 19, seasonWins: 0, seasonPodiums: 0),
    ],
  ),

  // ── Kick Sauber ──────────────────────────────────────────
  TeamProfile(
    name: 'Kick Sauber', fullName: 'Stake F1 Team Kick Sauber',
    base: 'Hinwil, Switzerland', powerUnit: 'Ferrari', chassis: 'C46',
    teamChief: 'Mattia Binotto', technicalChief: 'Jan Monchaux',
    reserveDriver: 'Théo Pourchaire', firstEntry: 1993,
    history: 'The Swiss-based outfit has been a fixture in Formula 1 since 1993. Currently operating as Kick Sauber, the team is transitioning to become the Audi works team from 2026 onward. They field Nico Hülkenberg and rookie Gabriel Bortoleto as they begin an exciting new chapter.',
    seasonPoints: 0, seasonPosition: 10, seasonWins: 0,
    allTimeChampionships: 0, allTimeWins: 1, allTimePoles: 1, allTimeFastestLaps: 5,
    drivers: [
      TeamDriverInfo(name: 'Nico Hülkenberg',   number: 27, nationality: 'DE', nationalityFull: 'German',    age: 38, seasonPts: 0, seasonPos: 17, seasonWins: 0, seasonPodiums: 0),
      TeamDriverInfo(name: 'Gabriel Bortoleto', number: 5,  nationality: 'BR', nationalityFull: 'Brazilian', age: 21, seasonPts: 0, seasonPos: 20, seasonWins: 0, seasonPodiums: 0),
    ],
  ),

  // ── McLaren ──────────────────────────────────────────────
  TeamProfile(
    name: 'McLaren', fullName: 'McLaren Formula 1 Team',
    base: 'Woking, United Kingdom', powerUnit: 'Mercedes', chassis: 'MCL39',
    teamChief: 'Andrea Stella', technicalChief: 'Peter Prodromou',
    reserveDriver: 'Pato O\'Ward', firstEntry: 1966,
    history: 'McLaren is one of the most successful teams in Formula 1 history, with eight constructors\' championships and 12 drivers\' titles. After years rebuilding, the team returned to the top with Lando Norris claiming the 2025 Drivers\' Championship. They enter 2026 as defending constructors\' champions and firm title favourites.',
    seasonPoints: 43, seasonPosition: 1, seasonWins: 1,
    allTimeChampionships: 8, allTimeWins: 183, allTimePoles: 156, allTimeFastestLaps: 158,
    drivers: [
      TeamDriverInfo(name: 'Lando Norris',  number: 4,  nationality: 'GB', nationalityFull: 'British',    age: 24, seasonPts: 25, seasonPos: 1, seasonWins: 1, seasonPodiums: 1),
      TeamDriverInfo(name: 'Oscar Piastri', number: 81, nationality: 'AU', nationalityFull: 'Australian', age: 25, seasonPts: 18, seasonPos: 2, seasonWins: 0, seasonPodiums: 1),
    ],
  ),

  // ── Mercedes ─────────────────────────────────────────────
  TeamProfile(
    name: 'Mercedes', fullName: 'Mercedes-AMG PETRONAS Formula One Team',
    base: 'Brackley, United Kingdom', powerUnit: 'Mercedes', chassis: 'W16',
    teamChief: 'Toto Wolff', technicalChief: 'James Allison',
    reserveDriver: 'Mick Schumacher', firstEntry: 1954,
    history: 'Mercedes dominated Formula 1 with eight consecutive constructors\' championships from 2014 to 2021. After a difficult transition period, the Silver Arrows are rebuilding with George Russell as team leader and exciting rookie Kimi Antonelli alongside him for 2026.',
    seasonPoints: 10, seasonPosition: 4, seasonWins: 0,
    allTimeChampionships: 8, allTimeWins: 125, allTimePoles: 131, allTimeFastestLaps: 101,
    drivers: [
      TeamDriverInfo(name: 'George Russell',  number: 63, nationality: 'GB', nationalityFull: 'British',  age: 28, seasonPts: 8, seasonPos: 6, seasonWins: 0, seasonPodiums: 0),
      TeamDriverInfo(name: 'Kimi Antonelli', number: 12, nationality: 'IT', nationalityFull: 'Italian',  age: 19, seasonPts: 2, seasonPos: 9, seasonWins: 0, seasonPodiums: 0),
    ],
  ),

  // ── Racing Bulls ─────────────────────────────────────────
  TeamProfile(
    name: 'Racing Bulls', fullName: 'Visa Cash App Racing Bulls Formula One Team',
    base: 'Faenza, Italy', powerUnit: 'Honda RBPT', chassis: 'VCARB 02',
    teamChief: 'Laurent Mekies', technicalChief: 'Jody Egginton',
    reserveDriver: 'Ayumu Iwasa', firstEntry: 1985,
    history: 'Racing Bulls, formerly AlphaTauri and Toro Rosso, serves as the Red Bull junior team. Based in Faenza, Italy, the team has produced several F1 champions and continues to blood young talent. In 2026 they field Yuki Tsunoda and Isack Hadjar as they chase strong results in the midfield.',
    seasonPoints: 0, seasonPosition: 7, seasonWins: 0,
    allTimeChampionships: 0, allTimeWins: 2, allTimePoles: 1, allTimeFastestLaps: 4,
    drivers: [
      TeamDriverInfo(name: 'Yuki Tsunoda', number: 22, nationality: 'JP', nationalityFull: 'Japanese', age: 26, seasonPts: 0, seasonPos: 13, seasonWins: 0, seasonPodiums: 0),
      TeamDriverInfo(name: 'Isack Hadjar', number: 6,  nationality: 'FR', nationalityFull: 'French',   age: 21, seasonPts: 0, seasonPos: 12, seasonWins: 0, seasonPodiums: 0),
    ],
  ),

  // ── Red Bull Racing ──────────────────────────────────────
  TeamProfile(
    name: 'Red Bull Racing', fullName: 'Oracle Red Bull Racing',
    base: 'Milton Keynes, United Kingdom', powerUnit: 'Honda RBPT', chassis: 'RB21',
    teamChief: 'Christian Horner', technicalChief: 'Pierre Waché',
    reserveDriver: 'Jake Dennis', firstEntry: 2005,
    history: 'Red Bull Racing has been one of the most dominant forces in Formula 1 since their arrival in 2005. With four constructors\' championships and drivers\' titles for Vettel and Verstappen, they are perennial contenders. Max Verstappen leads the attack in 2026 alongside Liam Lawson.',
    seasonPoints: 16, seasonPosition: 3, seasonWins: 0,
    allTimeChampionships: 6, allTimeWins: 119, allTimePoles: 101, allTimeFastestLaps: 92,
    drivers: [
      TeamDriverInfo(name: 'Max Verstappen', number: 1,  nationality: 'NL', nationalityFull: 'Dutch',          age: 28, seasonPts: 15, seasonPos: 3,  seasonWins: 0, seasonPodiums: 1),
      TeamDriverInfo(name: 'Liam Lawson',    number: 30, nationality: 'NZ', nationalityFull: 'New Zealander', age: 24, seasonPts: 1,  seasonPos: 10, seasonWins: 0, seasonPodiums: 0),
    ],
  ),

  // ── Williams ─────────────────────────────────────────────
  TeamProfile(
    name: 'Williams', fullName: 'Williams Racing',
    base: 'Grove, United Kingdom', powerUnit: 'Mercedes', chassis: 'FW47',
    teamChief: 'James Vowles', technicalChief: 'Pat Fry',
    reserveDriver: 'Luke Browning', firstEntry: 1977,
    history: 'Williams is one of the most storied teams in Formula 1, with seven constructors\' championships between 1980 and 1997. After years of struggle, the team is on an upward trajectory under new ownership. In 2026 they field Carlos Sainz and Alex Albon as they target regular points finishes.',
    seasonPoints: 6, seasonPosition: 5, seasonWins: 0,
    allTimeChampionships: 7, allTimeWins: 114, allTimePoles: 128, allTimeFastestLaps: 133,
    drivers: [
      TeamDriverInfo(name: 'Carlos Sainz', number: 55, nationality: 'ES', nationalityFull: 'Spanish', age: 31, seasonPts: 6, seasonPos: 7,  seasonWins: 0, seasonPodiums: 0),
      TeamDriverInfo(name: 'Alex Albon',   number: 23, nationality: 'TH', nationalityFull: 'Thai',    age: 30, seasonPts: 0, seasonPos: 11, seasonWins: 0, seasonPodiums: 0),
    ],
  ),
];

// ═══════════════════════════════════════════════════════════
//  SHARED APPBAR + DRAWER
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
                    backgroundColor: Colors.redAccent));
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
            PopupMenuItem<String>(value: 'View Profile', child: ListTile(leading: const Icon(Icons.visibility, color: Colors.red), title: const Text('View Profile', style: TextStyle(color: Colors.red)))),
            PopupMenuItem<String>(value: 'Edit Profile', child: ListTile(leading: const Icon(Icons.edit,       color: Colors.red), title: const Text('Edit Profile', style: TextStyle(color: Colors.red)))),
            PopupMenuItem<String>(value: 'Settings',     child: ListTile(leading: const Icon(Icons.settings,  color: Colors.red), title: const Text('Settings',     style: TextStyle(color: Colors.red)))),
            const PopupMenuDivider(),
            PopupMenuItem<String>(value: 'Sign Out', child: ListTile(
              leading: const Icon(Icons.logout, color: _kRed),
              title: const Text('Sign Out', style: TextStyle(color: _kRed, fontWeight: FontWeight.bold)),
            )),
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
          gradient: LinearGradient(
            colors: [_kRed, Color(0xFF8B0000)],
            begin: Alignment.topLeft, end: Alignment.bottomRight,
          ),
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
          _StatChip(number: '10', label: 'Teams',   icon: Icons.groups),
          _StatChip(number: '20', label: 'Drivers', icon: Icons.person),
          _StatChip(number: '24', label: 'Races',   icon: Icons.flag),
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
//  TEAMS LIST SCREEN
// ═══════════════════════════════════════════════════════════

class TeamsScreen extends StatefulWidget {
  const TeamsScreen({super.key});
  @override
  State<TeamsScreen> createState() => _TeamsScreenState();
}

class _TeamsScreenState extends State<TeamsScreen> {
  final TextEditingController _search = TextEditingController();
  String _query = '';

  @override
  void dispose() { _search.dispose(); super.dispose(); }

  @override
  Widget build(BuildContext context) {
    final filtered = kAllTeams.where((t) =>
    t.name.toLowerCase().contains(_query.toLowerCase()) ||
        t.base.toLowerCase().contains(_query.toLowerCase())).toList();

    return Scaffold(
      backgroundColor: _kBg,
      appBar: _F1AppBar(
        leading: Builder(builder: (ctx) => IconButton(
          icon: const Icon(Icons.menu, color: Colors.white, size: 28),
          onPressed: () => Scaffold.of(ctx).openDrawer(),
        )),
      ),
      drawer: _buildDrawer(context),
      body: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        // Header
        const Padding(
          padding: EdgeInsets.fromLTRB(16, 16, 16, 0),
          child: Row(children: [
            Icon(Icons.shield, color: _kRed, size: 26),
            SizedBox(width: 10),
            Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text('2026 Teams',
                  style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold)),
              Text('10 Constructors · Formula 1 World Championship',
                  style: TextStyle(color: Colors.white54, fontSize: 13)),
            ]),
          ]),
        ),
        // Search
        Padding(
          padding: const EdgeInsets.all(16),
          child: TextField(
            controller: _search,
            style: const TextStyle(color: Colors.white),
            onChanged: (v) => setState(() => _query = v),
            decoration: InputDecoration(
              hintText: 'Search teams...',
              hintStyle: const TextStyle(color: Colors.white38),
              prefixIcon: const Icon(Icons.search, color: Colors.white38),
              filled: true,
              fillColor: _kCard,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide.none,
              ),
            ),
          ),
        ),
        // List
        Expanded(
          child: ListView.builder(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            itemCount: filtered.length,
            itemBuilder: (context, i) {
              final t = filtered[i];
              final color = _tc(t.name);
              final posLabel = 'P${t.seasonPosition}';
              return GestureDetector(
                onTap: () => Navigator.push(context,
                    MaterialPageRoute(builder: (_) => TeamDetailScreen(team: t))),
                child: Container(
                  margin: const EdgeInsets.only(bottom: 10),
                  decoration: BoxDecoration(
                    color: _kCard,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Padding(
                      padding: const EdgeInsets.fromLTRB(14, 14, 14, 8),
                      child: Row(children: [
                        // Team color dot
                        Container(
                          width: 44, height: 44,
                          decoration: BoxDecoration(
                            color: color.withValues(alpha: 0.2),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          alignment: Alignment.center,
                          child: CircleAvatar(radius: 10, backgroundColor: color),
                        ),
                        const SizedBox(width: 14),
                        Expanded(
                          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                            Text(t.name,
                                style: const TextStyle(color: Colors.white, fontSize: 16,
                                    fontWeight: FontWeight.bold)),
                            Text(t.base,
                                style: const TextStyle(color: Colors.white54, fontSize: 12)),
                          ]),
                        ),
                        Column(crossAxisAlignment: CrossAxisAlignment.end, children: [
                          Text('${t.seasonPoints} pts',
                              style: const TextStyle(color: Colors.white, fontSize: 14,
                                  fontWeight: FontWeight.bold)),
                          Text(posLabel,
                              style: TextStyle(color: color, fontSize: 12,
                                  fontWeight: FontWeight.bold)),
                        ]),
                        const SizedBox(width: 8),
                        const Icon(Icons.chevron_right, color: Colors.white38, size: 20),
                      ]),
                    ),
                    // Color bar
                    Container(
                      height: 2,
                      margin: const EdgeInsets.symmetric(horizontal: 14),
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [color, color.withValues(alpha: 0.1)],
                        ),
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                    // Driver chips
                    Padding(
                      padding: const EdgeInsets.fromLTRB(14, 8, 14, 12),
                      child: Row(children: [
                        ...t.drivers.map((d) => GestureDetector(
                          onTap: () {
                            final driver = kAllDrivers.firstWhere(
                                  (dr) => dr.name == d.name,
                              orElse: () => kAllDrivers.first,
                            );
                            Navigator.push(context, MaterialPageRoute(
                              builder: (_) => DriverDetailScreen(driver: driver),
                            ));
                          },
                          child: Container(
                            margin: const EdgeInsets.only(right: 8),
                            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                            decoration: BoxDecoration(
                              color: Colors.white10,
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Text(d.name,
                                style: const TextStyle(color: Colors.white70, fontSize: 12)),
                          ),
                        )),
                      ]),
                    ),
                  ]),
                ),
              );
            },
          ),
        ),
      ]),
    );
  }
}

// ═══════════════════════════════════════════════════════════
//  TEAM DETAIL SCREEN
// ═══════════════════════════════════════════════════════════

class TeamDetailScreen extends StatelessWidget {
  final TeamProfile team;
  const TeamDetailScreen({super.key, required this.team});

  @override
  Widget build(BuildContext context) {
    final color = _tc(team.name);

    return DefaultTabController(
      length: 3,
      child: Scaffold(
        backgroundColor: _kBg,
        appBar: _F1AppBar(
          leading: IconButton(
            icon: const Icon(Icons.arrow_back, color: Colors.white),
            onPressed: () => Navigator.pop(context),
          ),
        ),
        drawer: _buildDrawer(context),
        body: Column(children: [

          // ── Hero header ──
          Container(
            width: double.infinity,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [color.withValues(alpha: 0.3), _kBg],
                begin: Alignment.topLeft, end: Alignment.bottomRight,
              ),
            ),
            padding: const EdgeInsets.fromLTRB(16, 10, 16, 0),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Row(crossAxisAlignment: CrossAxisAlignment.center, children: [
                // Team badge
                Container(
                  width: 68, height: 68,
                  decoration: BoxDecoration(
                    color: color.withValues(alpha: 0.2),
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(color: color.withValues(alpha: 0.4), width: 1.5),
                  ),
                  alignment: Alignment.center,
                  child: CircleAvatar(radius: 16, backgroundColor: color),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    const Text('Constructor',
                        style: TextStyle(color: Colors.white38, fontSize: 11,
                            letterSpacing: 1.0)),
                    const SizedBox(height: 2),
                    Text(team.name,
                        style: const TextStyle(color: Colors.white, fontSize: 24,
                            fontWeight: FontWeight.bold)),
                    Text(team.base,
                        style: const TextStyle(color: Colors.white60, fontSize: 13)),
                    Text(team.powerUnit,
                        style: TextStyle(color: color, fontSize: 12)),
                  ]),
                ),
              ]),
              const SizedBox(height: 14),

              // Season stats row
              Row(children: [
                Expanded(child: _SeasonBox(value: '${team.seasonPoints}', label: 'Points',   color: color)),
                const SizedBox(width: 8),
                Expanded(child: _SeasonBox(value: 'P${team.seasonPosition}', label: 'Position', color: color)),
                const SizedBox(width: 8),
                Expanded(child: _SeasonBox(value: '${team.seasonWins}', label: 'Wins',      color: color)),
              ]),
              const SizedBox(height: 12),
            ]),
          ),

          // ── Tabs ──
          TabBar(
            labelColor: _kRed,
            unselectedLabelColor: Colors.white54,
            indicatorColor: _kRed,
            tabs: const [
              Tab(text: 'Overview'),
              Tab(text: 'Drivers'),
              Tab(text: 'Profile'),
            ],
          ),

          // ── Tab views ──
          Expanded(
            child: TabBarView(children: [
              _OverviewTab(team: team, color: color),
              _DriversTab(team: team, color: color),
              _ProfileTab(team: team),
            ]),
          ),
        ]),
      ),
    );
  }
}

// ── Season stat box ──────────────────────────────────────

class _SeasonBox extends StatelessWidget {
  final String value, label;
  final Color color;
  const _SeasonBox({required this.value, required this.label, required this.color});
  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(vertical: 12),
    decoration: BoxDecoration(
      color: color.withValues(alpha: 0.12),
      borderRadius: BorderRadius.circular(10),
    ),
    child: Column(children: [
      Text(value, style: const TextStyle(color: Colors.white, fontSize: 22,
          fontWeight: FontWeight.bold)),
      const SizedBox(height: 2),
      Text(label, style: const TextStyle(color: Colors.white54, fontSize: 11)),
    ]),
  );
}

// ── Tab 1: Overview ──────────────────────────────────────

class _OverviewTab extends StatelessWidget {
  final TeamProfile team;
  final Color color;
  const _OverviewTab({required this.team, required this.color});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(children: [
        // All-time stats
        _SectionCard(
          label: 'ALL-TIME STATISTICS',
          child: Column(children: [
            _StatRow(label: 'Championships', value: '${team.allTimeChampionships}'),
            _StatRow(label: 'Race Wins',     value: '${team.allTimeWins}'),
            _StatRow(label: 'Pole Positions',value: '${team.allTimePoles}'),
            _StatRow(label: 'Fastest Laps',  value: '${team.allTimeFastestLaps}'),
            _StatRow(label: 'First Entry',   value: '${team.firstEntry}', isLast: true),
          ]),
        ),
        const SizedBox(height: 14),
        // 2026 Drivers mini list
        _SectionCard(
          label: '2026 DRIVERS',
          child: Column(
            children: team.drivers.map((d) {
              final dc = _tc(team.name);
              return Column(children: [
                GestureDetector(
                  onTap: () {
                    final driver = kAllDrivers.firstWhere(
                          (dr) => dr.name == d.name,
                      orElse: () => kAllDrivers.first,
                    );
                    Navigator.push(context, MaterialPageRoute(
                      builder: (_) => DriverDetailScreen(driver: driver),
                    ));
                  },
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                    child: Row(children: [
                      Container(
                        width: 40, height: 40,
                        decoration: BoxDecoration(
                          color: dc.withValues(alpha: 0.2),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        alignment: Alignment.center,
                        child: Text('#${d.number}',
                            style: TextStyle(color: dc, fontSize: 12,
                                fontWeight: FontWeight.bold)),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                          Text(d.name,
                              style: const TextStyle(color: Colors.white, fontSize: 14,
                                  fontWeight: FontWeight.bold)),
                          Text('${d.nationality}  ${d.nationalityFull} · P${d.seasonPos} Championship',
                              style: const TextStyle(color: Colors.white38, fontSize: 11)),
                        ]),
                      ),
                      Column(crossAxisAlignment: CrossAxisAlignment.end, children: [
                        Text('${d.seasonPts}',
                            style: const TextStyle(color: Colors.white, fontSize: 15,
                                fontWeight: FontWeight.bold)),
                        const Text('pts', style: TextStyle(color: Colors.white38, fontSize: 11)),
                      ]),
                      const SizedBox(width: 6),
                      const Icon(Icons.chevron_right, color: Colors.white24, size: 18),
                    ]),
                  ),
                ),
                if (d != team.drivers.last)
                  const Divider(color: Colors.white12, height: 1),
              ]);
            }).toList(),
          ),
        ),
      ]),
    );
  }
}

// ── Tab 2: Drivers ───────────────────────────────────────

class _DriversTab extends StatelessWidget {
  final TeamProfile team;
  final Color color;
  const _DriversTab({required this.team, required this.color});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: team.drivers.map((d) {
          return GestureDetector(
            onTap: () {
              final driver = kAllDrivers.firstWhere(
                    (dr) => dr.name == d.name,
                orElse: () => kAllDrivers.first,
              );
              Navigator.push(context, MaterialPageRoute(
                builder: (_) => DriverDetailScreen(driver: driver),
              ));
            },
            child: Container(
              margin: const EdgeInsets.only(bottom: 14),
              decoration: BoxDecoration(
                color: _kCard,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: color.withValues(alpha: 0.3), width: 1),
              ),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                // Driver header
                Padding(
                  padding: const EdgeInsets.all(14),
                  child: Row(children: [
                    Container(
                      width: 52, height: 52,
                      decoration: BoxDecoration(
                        color: color.withValues(alpha: 0.2),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      alignment: Alignment.center,
                      child: Text('#${d.number}',
                          style: TextStyle(color: color, fontSize: 16,
                              fontWeight: FontWeight.w900)),
                    ),
                    const SizedBox(width: 14),
                    Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                      Row(children: [
                        Text('${d.nationality}  ',
                            style: const TextStyle(color: Colors.white54, fontSize: 12,
                                fontWeight: FontWeight.bold)),
                        Text(d.name,
                            style: const TextStyle(color: Colors.white, fontSize: 15,
                                fontWeight: FontWeight.bold)),
                      ]),
                      Text('${d.nationalityFull} · Age ${d.age}',
                          style: const TextStyle(color: Colors.white38, fontSize: 12)),
                    ]),
                    const Spacer(),
                    const Icon(Icons.chevron_right, color: Colors.white24, size: 20),
                  ]),
                ),
                // Stats grid
                Padding(
                  padding: const EdgeInsets.fromLTRB(14, 0, 14, 14),
                  child: Row(children: [
                    _DriverStatBox(value: '${d.seasonPts}',  label: '2026 Pts'),
                    const SizedBox(width: 8),
                    _DriverStatBox(value: 'P${d.seasonPos}', label: 'Champ Pos'),
                    const SizedBox(width: 8),
                    _DriverStatBox(value: '${d.seasonWins}', label: 'Wins'),
                    const SizedBox(width: 8),
                    _DriverStatBox(value: '${d.seasonPodiums}', label: 'Podiums'),
                  ]),
                ),
              ]),
            ),
          );
        }).toList(),
      ),
    );
  }
}

class _DriverStatBox extends StatelessWidget {
  final String value, label;
  const _DriverStatBox({required this.value, required this.label});
  @override
  Widget build(BuildContext context) => Expanded(
    child: Container(
      padding: const EdgeInsets.symmetric(vertical: 10),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.05),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(children: [
        Text(value, style: const TextStyle(color: Colors.white, fontSize: 16,
            fontWeight: FontWeight.bold)),
        const SizedBox(height: 2),
        Text(label, style: const TextStyle(color: Colors.white38, fontSize: 10)),
      ]),
    ),
  );
}

// ── Tab 3: Profile ───────────────────────────────────────

class _ProfileTab extends StatelessWidget {
  final TeamProfile team;
  const _ProfileTab({required this.team});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(children: [
        _SectionCard(
          label: 'TEAM PROFILE',
          child: Column(children: [
            _StatRow(label: 'Full Name',      value: team.fullName),
            _StatRow(label: 'Chassis',        value: team.chassis),
            _StatRow(label: 'Power Unit',     value: team.powerUnit),
            _StatRow(label: 'Base',           value: team.base),
            _StatRow(label: 'Team Chief',     value: team.teamChief),
            _StatRow(label: 'Technical Chief',value: team.technicalChief),
            _StatRow(label: 'Reserve Driver', value: team.reserveDriver),
            _StatRow(label: 'First Entry',    value: '${team.firstEntry}'),
            _StatRow(label: 'Championships',  value: '${team.allTimeChampionships}', isLast: true),
          ]),
        ),
        const SizedBox(height: 14),
        _SectionCard(
          label: 'TEAM HISTORY',
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 4, 16, 16),
            child: Text(team.history,
                style: const TextStyle(color: Colors.white70, fontSize: 14, height: 1.6)),
          ),
        ),
      ]),
    );
  }
}

// ═══════════════════════════════════════════════════════════
//  REUSABLE WIDGETS
// ═══════════════════════════════════════════════════════════

class _SectionCard extends StatelessWidget {
  final String label;
  final Widget child;
  const _SectionCard({required this.label, required this.child});

  @override
  Widget build(BuildContext context) => Container(
    width: double.infinity,
    decoration: BoxDecoration(
      color: _kCard,
      borderRadius: BorderRadius.circular(12),
      border: Border.all(color: Colors.white12, width: 0.5),
    ),
    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Padding(
        padding: const EdgeInsets.fromLTRB(16, 14, 16, 10),
        child: Text(label,
            style: const TextStyle(color: _kRed, fontSize: 12,
                fontWeight: FontWeight.bold, letterSpacing: 1.2)),
      ),
      child,
    ]),
  );
}

class _StatRow extends StatelessWidget {
  final String label, value;
  final bool isLast;
  const _StatRow({required this.label, required this.value, this.isLast = false});

  @override
  Widget build(BuildContext context) => Column(children: [
    Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 13),
      child: Row(children: [
        Text(label, style: const TextStyle(color: Colors.white54, fontSize: 14)),
        const Spacer(),
        Flexible(
          child: Text(value,
              textAlign: TextAlign.right,
              style: const TextStyle(color: Colors.white, fontSize: 14,
                  fontWeight: FontWeight.w600)),
        ),
      ]),
    ),
    if (!isLast) const Divider(color: Colors.white12, height: 1),
  ]);
}