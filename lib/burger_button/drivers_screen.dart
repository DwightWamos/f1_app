import 'package:flutter/material.dart';
import '../profile_button/profile_view_screen.dart';
import '../profile_button/edit_profile_screen.dart';
import '../profile_button/settings_screen.dart';
import 'teams_screen.dart';

// ═══════════════════════════════════════════════════════════
//  COLORS & HELPERS
// ═══════════════════════════════════════════════════════════

const Color _kRed  = Color(0xFFE10600);
const Color _kBg   = Color(0xFF0F0F0F);
const Color _kCard = Color(0xFF1C1C1E);

Color _teamColor(String team) {
  switch (team.toLowerCase()) {
    case 'mclaren':         return const Color(0xFFFF8000);
    case 'red bull racing': return const Color(0xFF3671C6);
    case 'ferrari':         return const Color(0xFFE8002D);
    case 'mercedes':        return const Color(0xFF27F4D2);
    case 'williams':        return const Color(0xFF64C4FF);
    case 'aston martin':    return const Color(0xFF229971);
    case 'racing bulls':    return const Color(0xFF6692FF);
    case 'alpine':          return const Color(0xFF0093CC);
    case 'haas':            return const Color(0xFFB6BABD);
    case 'kick sauber':     return const Color(0xFF52E252);
    default:                return Colors.grey;
  }
}

Color _numberBg(String team) => _teamColor(team).withValues(alpha: 0.25);

// ═══════════════════════════════════════════════════════════
//  DATA MODEL
// ═══════════════════════════════════════════════════════════

class DriverProfile {
  final String name;
  final String shortName;   // e.g. "NORRIS"
  final int number;
  final String nationality; // 2-letter code
  final String nationalityFull;
  final String team;
  final String dob;         // "23 Mar 1996"
  final int age;
  final String bio;
  // 2026 season stats
  final int seasonPoints;
  final int seasonPosition;
  final int seasonWins;
  // Career stats
  final int careerChampionships;
  final int careerWins;
  final int careerPodiums;
  final int careerPoles;
  final int careerFastestLaps;
  final int careerRaces;

  const DriverProfile({
    required this.name,
    required this.shortName,
    required this.number,
    required this.nationality,
    required this.nationalityFull,
    required this.team,
    required this.dob,
    required this.age,
    required this.bio,
    required this.seasonPoints,
    required this.seasonPosition,
    required this.seasonWins,
    required this.careerChampionships,
    required this.careerWins,
    required this.careerPodiums,
    required this.careerPoles,
    required this.careerFastestLaps,
    required this.careerRaces,
  });
}

// ═══════════════════════════════════════════════════════════
//  ALL 20 DRIVERS — 2026 SEASON  (alphabetical)
// ═══════════════════════════════════════════════════════════

const List<DriverProfile> kAllDrivers = [
  DriverProfile(
    name: 'Alex Albon', shortName: 'ALBON', number: 23,
    nationality: 'TH', nationalityFull: 'Thai', team: 'Williams',
    dob: '23 Mar 1996', age: 30,
    bio: 'Alexander Albon is a Thai-British racing driver. Born in London, he represents Thailand internationally. After a stint at Red Bull Racing, he returned to the grid with Williams in 2022 and has been a consistent performer for the team.',
    seasonPoints: 6, seasonPosition: 11, seasonWins: 0,
    careerChampionships: 0, careerWins: 0, careerPodiums: 2, careerPoles: 0, careerFastestLaps: 1, careerRaces: 117,
  ),
  DriverProfile(
    name: 'Fernando Alonso', shortName: 'ALONSO', number: 14,
    nationality: 'ES', nationalityFull: 'Spanish', team: 'Aston Martin',
    dob: '29 Jul 1981', age: 44,
    bio: 'Fernando Alonso is a two-time Formula 1 World Champion from Spain. One of the greatest drivers of his generation, he won back-to-back titles with Renault in 2005 and 2006. Known for his relentless racecraft and incredible longevity in the sport.',
    seasonPoints: 4, seasonPosition: 8, seasonWins: 0,
    careerChampionships: 2, careerWins: 32, careerPodiums: 106, careerPoles: 22, careerFastestLaps: 23, careerRaces: 400,
  ),
  DriverProfile(
    name: 'Kimi Antonelli', shortName: 'ANTONELLI', number: 12,
    nationality: 'IT', nationalityFull: 'Italian', team: 'Mercedes',
    dob: '25 Aug 2006', age: 19,
    bio: 'Andrea Kimi Antonelli is an Italian racing driver and one of the most exciting young talents in Formula 1. He joined Mercedes as a full-time driver in 2025, becoming one of the youngest drivers on the grid, and has impressed with his natural speed.',
    seasonPoints: 2, seasonPosition: 9, seasonWins: 0,
    careerChampionships: 0, careerWins: 0, careerPodiums: 1, careerPoles: 0, careerFastestLaps: 0, careerRaces: 22,
  ),
  DriverProfile(
    name: 'Oliver Bearman', shortName: 'BEARMAN', number: 87,
    nationality: 'GB', nationalityFull: 'British', team: 'Haas',
    dob: '8 May 2005', age: 20,
    bio: 'Oliver Bearman is a young British racing driver who made his Formula 1 debut as a substitute for Ferrari in 2024. He joined Haas as a full-time driver in 2025 and has shown great promise with his aggressive yet composed driving style.',
    seasonPoints: 0, seasonPosition: 19, seasonWins: 0,
    careerChampionships: 0, careerWins: 0, careerPodiums: 0, careerPoles: 0, careerFastestLaps: 0, careerRaces: 23,
  ),
  DriverProfile(
    name: 'Gabriel Bortoleto', shortName: 'BORTOLETO', number: 5,
    nationality: 'BR', nationalityFull: 'Brazilian', team: 'Kick Sauber',
    dob: '14 Oct 2004', age: 21,
    bio: 'Gabriel Bortoleto is a young Brazilian racing driver and the 2024 Formula 2 champion. He joined Kick Sauber in 2025 as a full-time Formula 1 driver, carrying the hopes of Brazilian motorsport as the latest in a long line of talented drivers from the country.',
    seasonPoints: 0, seasonPosition: 20, seasonWins: 0,
    careerChampionships: 0, careerWins: 0, careerPodiums: 0, careerPoles: 0, careerFastestLaps: 0, careerRaces: 22,
  ),
  DriverProfile(
    name: 'Jack Doohan', shortName: 'DOOHAN', number: 7,
    nationality: 'AU', nationalityFull: 'Australian', team: 'Alpine',
    dob: '20 Jan 2003', age: 23,
    bio: 'Jack Doohan is an Australian racing driver and son of MotoGP legend Mick Doohan. He joined Alpine as a full-time driver in 2025 after spending time as their reserve and test driver, showing speed and composure beyond his years.',
    seasonPoints: 0, seasonPosition: 18, seasonWins: 0,
    careerChampionships: 0, careerWins: 0, careerPodiums: 0, careerPoles: 0, careerFastestLaps: 0, careerRaces: 22,
  ),
  DriverProfile(
    name: 'Pierre Gasly', shortName: 'GASLY', number: 10,
    nationality: 'FR', nationalityFull: 'French', team: 'Alpine',
    dob: '7 Feb 1996', age: 30,
    bio: 'Pierre Gasly is a French Formula 1 driver known for his remarkable victory at the 2020 Italian Grand Prix with AlphaTauri. After spells at Red Bull Racing and AlphaTauri/Racing Bulls, he joined Alpine in 2023 and has been a consistent points scorer.',
    seasonPoints: 0, seasonPosition: 15, seasonWins: 0,
    careerChampionships: 0, careerWins: 1, careerPodiums: 4, careerPoles: 0, careerFastestLaps: 3, careerRaces: 152,
  ),
  DriverProfile(
    name: 'Lewis Hamilton', shortName: 'HAMILTON', number: 44,
    nationality: 'GB', nationalityFull: 'British', team: 'Ferrari',
    dob: '7 Jan 1985', age: 41,
    bio: 'Sir Lewis Hamilton is a seven-time Formula 1 World Champion, widely regarded as one of the greatest drivers of all time. The British icon joined Ferrari in 2025 after over a decade with Mercedes, seeking an eighth championship with the Scuderia.',
    seasonPoints: 10, seasonPosition: 5, seasonWins: 0,
    careerChampionships: 7, careerWins: 104, careerPodiums: 201, careerPoles: 104, careerFastestLaps: 67, careerRaces: 352,
  ),
  DriverProfile(
    name: 'Isack Hadjar', shortName: 'HADJAR', number: 6,
    nationality: 'FR', nationalityFull: 'French', team: 'Racing Bulls',
    dob: '28 Sep 2004', age: 21,
    bio: 'Isack Hadjar is a French-Algerian racing driver who joined Racing Bulls for the 2025 season. The 2024 Formula 2 runner-up is one of the most highly rated young drivers in the paddock, known for his qualifying pace and race intelligence.',
    seasonPoints: 0, seasonPosition: 12, seasonWins: 0,
    careerChampionships: 0, careerWins: 0, careerPodiums: 0, careerPoles: 0, careerFastestLaps: 0, careerRaces: 22,
  ),
  DriverProfile(
    name: 'Nico Hülkenberg', shortName: 'HULKENBERG', number: 27,
    nationality: 'DE', nationalityFull: 'German', team: 'Kick Sauber',
    dob: '19 Aug 1987', age: 38,
    bio: 'Nico Hülkenberg is a German Formula 1 veteran known for his consistent pace and technical feedback. Despite holding the record for most F1 starts without a podium, he remains a respected figure in the paddock and joined Kick Sauber in 2025.',
    seasonPoints: 0, seasonPosition: 17, seasonWins: 0,
    careerChampionships: 0, careerWins: 0, careerPodiums: 0, careerPoles: 1, careerFastestLaps: 2, careerRaces: 230,
  ),
  DriverProfile(
    name: 'Liam Lawson', shortName: 'LAWSON', number: 30,
    nationality: 'NZ', nationalityFull: 'New Zealander', team: 'Red Bull Racing',
    dob: '11 Feb 2002', age: 24,
    bio: 'Liam Lawson is a New Zealand racing driver who became a full-time Red Bull Racing driver in 2025. The former Formula 2 standout impressed during multiple substitute appearances before earning his seat alongside Max Verstappen at the top team.',
    seasonPoints: 1, seasonPosition: 10, seasonWins: 0,
    careerChampionships: 0, careerWins: 0, careerPodiums: 0, careerPoles: 0, careerFastestLaps: 0, careerRaces: 28,
  ),
  DriverProfile(
    name: 'Charles Leclerc', shortName: 'LECLERC', number: 16,
    nationality: 'MC', nationalityFull: 'Monégasque', team: 'Ferrari',
    dob: '16 Oct 1997', age: 28,
    bio: 'Charles Leclerc is a Monégasque Formula 1 driver and one of the most talented drivers of his generation. The Ferrari icon has been with the Scuderia since 2019 and has consistently shown exceptional speed, particularly in qualifying.',
    seasonPoints: 12, seasonPosition: 4, seasonWins: 0,
    careerChampionships: 0, careerWins: 8, careerPodiums: 40, careerPoles: 25, careerFastestLaps: 10, careerRaces: 152,
  ),
  DriverProfile(
    name: 'Lando Norris', shortName: 'NORRIS', number: 4,
    nationality: 'GB', nationalityFull: 'British', team: 'McLaren',
    dob: '13 Nov 2001', age: 24,
    bio: 'Lando Norris is the 2025 Formula 1 World Champion, claiming McLaren\'s first drivers\' title since 2008. The British driver is known for his exceptional natural speed, precise racecraft, and popular personality both on and off the track.',
    seasonPoints: 25, seasonPosition: 1, seasonWins: 1,
    careerChampionships: 1, careerWins: 8, careerPodiums: 38, careerPoles: 12, careerFastestLaps: 8, careerRaces: 128,
  ),
  DriverProfile(
    name: 'Esteban Ocon', shortName: 'OCON', number: 31,
    nationality: 'FR', nationalityFull: 'French', team: 'Haas',
    dob: '17 Sep 1996', age: 29,
    bio: 'Esteban Ocon is a French Formula 1 driver who joined Haas in 2025. Known for his determined driving style and never-give-up attitude, he scored his maiden win at the 2021 Hungarian Grand Prix and brings valuable experience to the American team.',
    seasonPoints: 0, seasonPosition: 16, seasonWins: 0,
    careerChampionships: 0, careerWins: 1, careerPodiums: 3, careerPoles: 0, careerFastestLaps: 1, careerRaces: 170,
  ),
  DriverProfile(
    name: 'Oscar Piastri', shortName: 'PIASTRI', number: 81,
    nationality: 'AU', nationalityFull: 'Australian', team: 'McLaren',
    dob: '6 Apr 2001', age: 25,
    bio: 'Oscar Piastri is an Australian Formula 1 driver and one of the brightest stars in the sport. The 2021 Formula 2 champion joined McLaren in 2023 and has impressed with consistent performances and multiple race victories.',
    seasonPoints: 18, seasonPosition: 2, seasonWins: 0,
    careerChampionships: 0, careerWins: 4, careerPodiums: 18, careerPoles: 3, careerFastestLaps: 4, careerRaces: 62,
  ),
  DriverProfile(
    name: 'George Russell', shortName: 'RUSSELL', number: 63,
    nationality: 'GB', nationalityFull: 'British', team: 'Mercedes',
    dob: '15 Feb 1998', age: 28,
    bio: 'George Russell is a British Formula 1 driver and team leader at Mercedes. Known for his meticulous preparation and precise driving style, he has established himself as one of the leading drivers in the field since joining the Silver Arrows in 2022.',
    seasonPoints: 8, seasonPosition: 6, seasonWins: 0,
    careerChampionships: 0, careerWins: 3, careerPodiums: 18, careerPoles: 4, careerFastestLaps: 6, careerRaces: 128,
  ),
  DriverProfile(
    name: 'Carlos Sainz', shortName: 'SAINZ', number: 55,
    nationality: 'ES', nationalityFull: 'Spanish', team: 'Williams',
    dob: '1 Sep 1994', age: 31,
    bio: 'Carlos Sainz Jr. is a Spanish Formula 1 driver who joined Williams in 2025. Son of rally legend Carlos Sainz Sr., he has established himself as a consistent race winner and podium finisher, known for his meticulous approach and racecraft.',
    seasonPoints: 6, seasonPosition: 7, seasonWins: 0,
    careerChampionships: 0, careerWins: 4, careerPodiums: 24, careerPoles: 5, careerFastestLaps: 4, careerRaces: 206,
  ),
  DriverProfile(
    name: 'Lance Stroll', shortName: 'STROLL', number: 18,
    nationality: 'CA', nationalityFull: 'Canadian', team: 'Aston Martin',
    dob: '29 Oct 1998', age: 27,
    bio: 'Lance Stroll is a Canadian Formula 1 driver and son of Aston Martin team owner Lawrence Stroll. Since joining the team, he has scored multiple podiums and demonstrated growth as a racing driver, particularly in wet conditions.',
    seasonPoints: 0, seasonPosition: 14, seasonWins: 0,
    careerChampionships: 0, careerWins: 0, careerPodiums: 3, careerPoles: 1, careerFastestLaps: 0, careerRaces: 164,
  ),
  DriverProfile(
    name: 'Yuki Tsunoda', shortName: 'TSUNODA', number: 22,
    nationality: 'JP', nationalityFull: 'Japanese', team: 'Racing Bulls',
    dob: '11 May 2000', age: 26,
    bio: 'Yuki Tsunoda is a Japanese Formula 1 driver who has been with the Red Bull junior team since 2021. Known for his feisty character and raw speed, he has matured significantly over the seasons and consistently challenges for points.',
    seasonPoints: 0, seasonPosition: 13, seasonWins: 0,
    careerChampionships: 0, careerWins: 0, careerPodiums: 0, careerPoles: 0, careerFastestLaps: 2, careerRaces: 106,
  ),
  DriverProfile(
    name: 'Max Verstappen', shortName: 'VERSTAPPEN', number: 1,
    nationality: 'NL', nationalityFull: 'Dutch', team: 'Red Bull Racing',
    dob: '30 Sep 1997', age: 28,
    bio: 'Max Verstappen is a four-time Formula 1 World Champion and one of the most dominant drivers in the history of the sport. The Dutch sensation joined Red Bull Racing in 2016 and has since redefined what is possible in Formula 1 with his extraordinary skill and racecraft.',
    seasonPoints: 15, seasonPosition: 3, seasonWins: 0,
    careerChampionships: 4, careerWins: 63, careerPodiums: 110, careerPoles: 42, careerFastestLaps: 32, careerRaces: 212,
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
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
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
          ListTile(
            leading: const Icon(Icons.calendar_today, color: Colors.red),
            title: const Text('Schedule', style: TextStyle(color: Colors.white)),
            onTap: () { Navigator.pop(context); Navigator.pushNamed(context, '/schedule'); },
          ),
          ListTile(
            leading: const Icon(Icons.emoji_events, color: Colors.red),
            title: const Text('Results', style: TextStyle(color: Colors.white)),
            onTap: () { Navigator.pop(context); Navigator.pushNamed(context, '/results'); },
          ),
          ListTile(
            leading: const Icon(Icons.people, color: Colors.red),
            title: const Text('Drivers', style: TextStyle(color: Colors.white)),
            onTap: () { Navigator.pop(context); Navigator.pushNamed(context, '/drivers'); },
          ),
          ListTile(
            leading: const Icon(Icons.groups, color: Colors.red),
            title: const Text('Teams', style: TextStyle(color: Colors.white)),
            onTap: () { Navigator.pop(context); Navigator.pushNamed(context, '/teams'); },
          ),
          ListTile(
            leading: const Icon(Icons.emoji_events, color: Colors.yellow),
            title: const Text('Championship Prediction', style: TextStyle(color: Colors.yellow)),
            onTap: () => Navigator.pop(context),
          ),
        ]),
      ),
      Container(
        padding: const EdgeInsets.all(20),
        color: _kCard,
        child: const Row(mainAxisAlignment: MainAxisAlignment.spaceAround, children: [
          _StatChip(number: '20', label: 'Drivers', icon: Icons.person),
          _StatChip(number: '10', label: 'Teams',   icon: Icons.group),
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
    Text(label, style: const TextStyle(color: Colors.white70, fontSize: 11)),
  ]);
}

// ═══════════════════════════════════════════════════════════
//  DRIVERS LIST SCREEN
// ═══════════════════════════════════════════════════════════

class DriversScreen extends StatefulWidget {
  const DriversScreen({super.key});
  @override
  State<DriversScreen> createState() => _DriversScreenState();
}

class _DriversScreenState extends State<DriversScreen> {
  final TextEditingController _search = TextEditingController();
  String _query = '';

  @override
  void dispose() {
    _search.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final filtered = kAllDrivers.where((d) {
      final q = _query.toLowerCase();
      return d.name.toLowerCase().contains(q) ||
          d.team.toLowerCase().contains(q) ||
          d.nationality.toLowerCase().contains(q);
    }).toList();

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
        // ── Header ──
        const Padding(
          padding: EdgeInsets.fromLTRB(16, 16, 16, 0),
          child: Row(children: [
            Icon(Icons.people, color: _kRed, size: 26),
            SizedBox(width: 10),
            Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text('2026 Drivers',
                  style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold)),
              Text('20 Drivers · Formula 1 World Championship',
                  style: TextStyle(color: Colors.white54, fontSize: 13)),
            ]),
          ]),
        ),
        // ── Search ──
        Padding(
          padding: const EdgeInsets.all(16),
          child: TextField(
            controller: _search,
            style: const TextStyle(color: Colors.white),
            onChanged: (v) => setState(() => _query = v),
            decoration: InputDecoration(
              hintText: 'Search drivers or teams...',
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
        // ── List ──
        Expanded(
          child: ListView.builder(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            itemCount: filtered.length,
            itemBuilder: (context, i) {
              final d = filtered[i];
              final tc = _teamColor(d.team);
              return GestureDetector(
                onTap: () => Navigator.push(context,
                    MaterialPageRoute(builder: (_) => DriverDetailScreen(driver: d))),
                child: Container(
                  margin: const EdgeInsets.only(bottom: 10),
                  decoration: BoxDecoration(
                    color: _kCard,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                    child: Row(children: [
                      // Number badge
                      Container(
                        width: 52, height: 52,
                        decoration: BoxDecoration(
                          color: _numberBg(d.team),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        alignment: Alignment.center,
                        child: Text('#${d.number}',
                            style: TextStyle(
                              color: tc,
                              fontSize: 15,
                              fontWeight: FontWeight.w900,
                            )),
                      ),
                      const SizedBox(width: 14),
                      // Name + team
                      Expanded(
                        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                          Row(children: [
                            Text('${d.nationality}  ',
                                style: const TextStyle(color: Colors.white54, fontSize: 12,
                                    fontWeight: FontWeight.bold)),
                            Text(d.name,
                                style: const TextStyle(color: Colors.white, fontSize: 15,
                                    fontWeight: FontWeight.bold)),
                          ]),
                          const SizedBox(height: 4),
                          Row(children: [
                            CircleAvatar(radius: 5, backgroundColor: tc),
                            const SizedBox(width: 6),
                            Text(d.team,
                                style: TextStyle(color: tc, fontSize: 13)),
                          ]),
                        ]),
                      ),
                      // Points + wins
                      Column(crossAxisAlignment: CrossAxisAlignment.end, children: [
                        Text('${d.seasonPoints} pts',
                            style: const TextStyle(color: Colors.white, fontSize: 14,
                                fontWeight: FontWeight.bold)),
                        Text('${d.seasonWins} wins',
                            style: const TextStyle(color: Colors.white38, fontSize: 12)),
                      ]),
                      const SizedBox(width: 8),
                      const Icon(Icons.chevron_right, color: Colors.white38, size: 20),
                    ]),
                  ),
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
//  DRIVER DETAIL SCREEN
// ═══════════════════════════════════════════════════════════

class DriverDetailScreen extends StatelessWidget {
  final DriverProfile driver;
  const DriverDetailScreen({super.key, required this.driver});

  @override
  Widget build(BuildContext context) {
    final tc = _teamColor(driver.team);

    return Scaffold(
      backgroundColor: _kBg,
      appBar: _F1AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      drawer: _buildDrawer(context),
      body: SingleChildScrollView(
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [



          // ── Hero header ──
          Container(
            width: double.infinity,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [tc.withValues(alpha: 0.25), _kBg],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 20),
            child: Row(crossAxisAlignment: CrossAxisAlignment.center, children: [
              // Number badge large
              Container(
                width: 72, height: 72,
                decoration: BoxDecoration(
                  color: _numberBg(driver.team),
                  borderRadius: BorderRadius.circular(14),
                ),
                alignment: Alignment.center,
                child: Text('#${driver.number}',
                    style: TextStyle(
                      color: tc,
                      fontSize: 20,
                      fontWeight: FontWeight.w900,
                    )),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  // Nationality row
                  Row(children: [
                    Text(driver.nationality,
                        style: const TextStyle(color: Colors.white54, fontSize: 13,
                            fontWeight: FontWeight.bold)),
                    const SizedBox(width: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                      decoration: BoxDecoration(
                        color: Colors.white12,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(driver.nationalityFull,
                          style: const TextStyle(color: Colors.white70, fontSize: 11)),
                    ),
                  ]),
                  const SizedBox(height: 4),
                  Text(driver.name,
                      style: const TextStyle(color: Colors.white, fontSize: 24,
                          fontWeight: FontWeight.bold)),
                  const SizedBox(height: 6),
                  Row(children: [
                    CircleAvatar(radius: 5, backgroundColor: tc),
                    const SizedBox(width: 6),
                    Text(driver.team, style: TextStyle(color: tc, fontSize: 14,
                        fontWeight: FontWeight.w600)),
                  ]),
                ]),
              ),
            ]),
          ),

          const SizedBox(height: 8),

          // ── 2026 Season stats ──
          _Section(
            label: '2026 SEASON',
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _SeasonStat(value: '${driver.seasonPoints}', label: 'Points'),
                _vDivider(),
                _SeasonStat(value: 'P${driver.seasonPosition}', label: 'Championship'),
                _vDivider(),
                _SeasonStat(value: '${driver.seasonWins}', label: 'Wins'),
              ],
            ),
          ),

          const SizedBox(height: 12),

          // ── Driver Info ──
          _Section(
            label: 'DRIVER INFO',
            child: Column(children: [
              _InfoRow(label: 'Full Name',     value: driver.name),
              _InfoRow(label: 'Date of Birth', value: driver.dob),
              _InfoRow(label: 'Age',           value: '${driver.age} years old'),
              _InfoRow(label: 'Nationality',   value: '${driver.nationality}  ${driver.nationalityFull}'),
              _InfoRow(label: 'Team',          value: driver.team),
              _InfoRow(label: 'Car Number',    value: '#${driver.number}', isLast: true),
            ]),
          ),

          const SizedBox(height: 12),

          // ── Career Statistics ──
          _Section(
            label: 'CAREER STATISTICS',
            child: Column(children: [
              Row(children: [
                Expanded(child: _CareerStatCell(icon: Icons.emoji_events, label: 'Championships', value: '${driver.careerChampionships}')),
                const VerticalDivider(color: Colors.white12, width: 1),
                Expanded(child: _CareerStatCell(icon: Icons.flag,         label: 'Race Wins',     value: '${driver.careerWins}')),
              ]),
              const Divider(color: Colors.white12, height: 1),
              Row(children: [
                Expanded(child: _CareerStatCell(icon: Icons.star_border,  label: 'Podiums',       value: '${driver.careerPodiums}')),
                const VerticalDivider(color: Colors.white12, width: 1),
                Expanded(child: _CareerStatCell(icon: Icons.speed,        label: 'Pole Positions',value: '${driver.careerPoles}')),
              ]),
              const Divider(color: Colors.white12, height: 1),
              Row(children: [
                Expanded(child: _CareerStatCell(icon: Icons.bolt,         label: 'Fastest Laps',  value: '${driver.careerFastestLaps}')),
                const VerticalDivider(color: Colors.white12, width: 1),
                Expanded(child: _CareerStatCell(icon: Icons.flag_outlined, label: 'Total Races',  value: '${driver.careerRaces}')),
              ]),
            ]),
          ),

          const SizedBox(height: 12),

          // ── Biography ──
          _Section(
            label: 'BIOGRAPHY',
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 4, 16, 16),
              child: Text(driver.bio,
                  style: const TextStyle(color: Colors.white70, fontSize: 14, height: 1.6)),
            ),
          ),

          const SizedBox(height: 16),

          // ── View Team button ──
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 32),
            child: SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: tc,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
                onPressed: () {
                  final team = kAllTeams.firstWhere(
                        (t) => t.name.toLowerCase() == driver.team.toLowerCase(),
                    orElse: () => kAllTeams.first,
                  );
                  Navigator.push(context, MaterialPageRoute(
                    builder: (_) => TeamDetailScreen(team: team),
                  ));
                },
                child: Text('View ${driver.team} Team',
                    style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold)),
              ),
            ),
          ),
        ]),
      ),
    );
  }
}

// ═══════════════════════════════════════════════════════════
//  REUSABLE SMALL WIDGETS
// ═══════════════════════════════════════════════════════════

class _Section extends StatelessWidget {
  final String label;
  final Widget child;
  const _Section({required this.label, required this.child});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Container(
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
      ),
    );
  }
}

class _SeasonStat extends StatelessWidget {
  final String value, label;
  const _SeasonStat({required this.value, required this.label});
  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 12),
    child: Column(children: [
      Text(value, style: const TextStyle(color: Colors.white, fontSize: 26,
          fontWeight: FontWeight.bold)),
      const SizedBox(height: 4),
      Text(label, style: const TextStyle(color: Colors.white54, fontSize: 12)),
    ]),
  );
}

Widget _vDivider() => Container(width: 1, height: 48, color: Colors.white12);

class _InfoRow extends StatelessWidget {
  final String label, value;
  final bool isLast;
  const _InfoRow({required this.label, required this.value, this.isLast = false});
  @override
  Widget build(BuildContext context) => Column(children: [
    Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(children: [
        Text(label, style: const TextStyle(color: Colors.white54, fontSize: 14)),
        const Spacer(),
        Text(value, style: const TextStyle(color: Colors.white, fontSize: 14,
            fontWeight: FontWeight.w600)),
      ]),
    ),
    if (!isLast) const Divider(color: Colors.white12, height: 1),
  ]);
}

class _CareerStatCell extends StatelessWidget {
  final IconData icon;
  final String label, value;
  const _CareerStatCell({required this.icon, required this.label, required this.value});
  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.all(16),
    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Row(children: [
        Icon(icon, color: Colors.white38, size: 16),
        const SizedBox(width: 6),
        Text(label, style: const TextStyle(color: Colors.white54, fontSize: 12)),
      ]),
      const SizedBox(height: 6),
      Text(value, style: const TextStyle(color: Colors.white, fontSize: 22,
          fontWeight: FontWeight.bold)),
    ]),
  );
}