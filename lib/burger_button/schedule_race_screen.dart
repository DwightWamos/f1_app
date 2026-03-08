import 'package:flutter/material.dart';
import '../profile_button/profile_view_screen.dart';
import '../profile_button/edit_profile_screen.dart';
import '../profile_button/settings_screen.dart';
import 'results_screen.dart';

// ─────────────────────────────────────────────
//  DATA MODEL
// ─────────────────────────────────────────────

class RaceSession {
  final String label;
  final String name;
  final String date;
  final String time;
  final Color color;

  const RaceSession({
    required this.label,
    required this.name,
    required this.date,
    required this.time,
    required this.color,
  });
}

class RaceWeekend {
  final int round;
  final String code;
  final String name;
  final String circuit;
  final String city;
  final String dates;
  final bool sprint;
  final bool completed;
  final List<RaceSession> sessions;

  const RaceWeekend({
    required this.round,
    required this.code,
    required this.name,
    required this.circuit,
    required this.city,
    required this.dates,
    required this.sprint,
    required this.completed,
    required this.sessions,
  });
}

const Color _red    = Color(0xFFE10600);
const Color _yellow = Color(0xFFFFD700);
const Color _grey   = Color(0xFF6E6E6E);

List<RaceWeekend> get allRaces => [
  RaceWeekend(
    round: 1, code: 'AU', name: 'Australian Grand Prix',
    circuit: 'Albert Park Circuit', city: 'Melbourne, Australia',
    dates: 'Mar 13-16', sprint: false, completed: true,
    sessions: [
      RaceSession(label:'FP',    name:'Practice 1',       date:'March 13, 2026', time:'11:30', color: _grey),
      RaceSession(label:'FP',    name:'Practice 2',       date:'March 13, 2026', time:'15:00', color: _grey),
      RaceSession(label:'FP',    name:'Practice 3',       date:'March 14, 2026', time:'11:30', color: _grey),
      RaceSession(label:'QUALI', name:'Qualifying',       date:'March 14, 2026', time:'15:00', color: _yellow),
      RaceSession(label:'RACE',  name:'Race',             date:'March 16, 2026', time:'15:00', color: _red),
    ],
  ),
  RaceWeekend(
    round: 2, code: 'CN', name: 'Chinese Grand Prix',
    circuit: 'Shanghai International Circuit', city: 'Shanghai, China',
    dates: 'Mar 20-23', sprint: true, completed: false,
    sessions: [
      RaceSession(label:'FP',    name:'Practice 1',       date:'March 20, 2026', time:'11:30', color: _grey),
      RaceSession(label:'SQ',    name:'Sprint Qualifying',date:'March 20, 2026', time:'15:00', color: _yellow),
      RaceSession(label:'SR',    name:'Sprint Race',      date:'March 21, 2026', time:'11:00', color: _red),
      RaceSession(label:'QUALI', name:'Qualifying',       date:'March 21, 2026', time:'15:00', color: _yellow),
      RaceSession(label:'RACE',  name:'Race',             date:'March 23, 2026', time:'15:00', color: _red),
    ],
  ),
  RaceWeekend(
    round: 3, code: 'JP', name: 'Japanese Grand Prix',
    circuit: 'Suzuka International Racing Course', city: 'Suzuka, Japan',
    dates: 'Mar 27-30', sprint: false, completed: false,
    sessions: [
      RaceSession(label:'FP',    name:'Practice 1',  date:'March 27, 2026', time:'11:30', color: _grey),
      RaceSession(label:'FP',    name:'Practice 2',  date:'March 27, 2026', time:'15:00', color: _grey),
      RaceSession(label:'FP',    name:'Practice 3',  date:'March 28, 2026', time:'11:30', color: _grey),
      RaceSession(label:'QUALI', name:'Qualifying',  date:'March 28, 2026', time:'15:00', color: _yellow),
      RaceSession(label:'RACE',  name:'Race',        date:'March 30, 2026', time:'14:00', color: _red),
    ],
  ),
  RaceWeekend(
    round: 4, code: 'BH', name: 'Bahrain Grand Prix',
    circuit: 'Bahrain International Circuit', city: 'Sakhir, Bahrain',
    dates: 'Apr 10-13', sprint: false, completed: false,
    sessions: [
      RaceSession(label:'FP',    name:'Practice 1',  date:'April 10, 2026', time:'15:30', color: _grey),
      RaceSession(label:'FP',    name:'Practice 2',  date:'April 10, 2026', time:'19:00', color: _grey),
      RaceSession(label:'FP',    name:'Practice 3',  date:'April 11, 2026', time:'15:30', color: _grey),
      RaceSession(label:'QUALI', name:'Qualifying',  date:'April 11, 2026', time:'19:00', color: _yellow),
      RaceSession(label:'RACE',  name:'Race',        date:'April 13, 2026', time:'18:00', color: _red),
    ],
  ),
  RaceWeekend(
    round: 5, code: 'SA', name: 'Saudi Arabian Grand Prix',
    circuit: 'Jeddah Corniche Circuit', city: 'Jeddah, Saudi Arabia',
    dates: 'Apr 17-20', sprint: false, completed: false,
    sessions: [
      RaceSession(label:'FP',    name:'Practice 1',  date:'April 17, 2026', time:'17:30', color: _grey),
      RaceSession(label:'FP',    name:'Practice 2',  date:'April 17, 2026', time:'21:00', color: _grey),
      RaceSession(label:'FP',    name:'Practice 3',  date:'April 18, 2026', time:'17:30', color: _grey),
      RaceSession(label:'QUALI', name:'Qualifying',  date:'April 18, 2026', time:'21:00', color: _yellow),
      RaceSession(label:'RACE',  name:'Race',        date:'April 20, 2026', time:'20:00', color: _red),
    ],
  ),
  RaceWeekend(
    round: 6, code: 'US', name: 'Miami Grand Prix',
    circuit: 'Miami International Autodrome', city: 'Miami, USA',
    dates: 'May 1-4', sprint: true, completed: false,
    sessions: [
      RaceSession(label:'FP',    name:'Practice 1',       date:'May 1, 2026', time:'12:30', color: _grey),
      RaceSession(label:'SQ',    name:'Sprint Qualifying',date:'May 1, 2026', time:'16:30', color: _yellow),
      RaceSession(label:'SR',    name:'Sprint Race',      date:'May 2, 2026', time:'12:00', color: _red),
      RaceSession(label:'QUALI', name:'Qualifying',       date:'May 2, 2026', time:'16:00', color: _yellow),
      RaceSession(label:'RACE',  name:'Race',             date:'May 4, 2026', time:'15:00', color: _red),
    ],
  ),
  RaceWeekend(
    round: 7, code: 'CA', name: 'Canadian Grand Prix',
    circuit: 'Circuit Gilles Villeneuve', city: 'Montreal, Canada',
    dates: 'May 22-25', sprint: true, completed: false,
    sessions: [
      RaceSession(label:'FP',    name:'Practice 1',       date:'May 22, 2026', time:'12:30', color: _grey),
      RaceSession(label:'SQ',    name:'Sprint Qualifying',date:'May 22, 2026', time:'16:30', color: _yellow),
      RaceSession(label:'SR',    name:'Sprint Race',      date:'May 23, 2026', time:'12:00', color: _red),
      RaceSession(label:'QUALI', name:'Qualifying',       date:'May 23, 2026', time:'16:00', color: _yellow),
      RaceSession(label:'RACE',  name:'Race',             date:'May 25, 2026', time:'14:00', color: _red),
    ],
  ),
  RaceWeekend(
    round: 8, code: 'MC', name: 'Monaco Grand Prix',
    circuit: 'Circuit de Monaco', city: 'Monte Carlo, Monaco',
    dates: 'May 28-31', sprint: false, completed: false,
    sessions: [
      RaceSession(label:'FP',    name:'Practice 1',  date:'May 28, 2026', time:'12:30', color: _grey),
      RaceSession(label:'FP',    name:'Practice 2',  date:'May 28, 2026', time:'16:00', color: _grey),
      RaceSession(label:'FP',    name:'Practice 3',  date:'May 29, 2026', time:'12:30', color: _grey),
      RaceSession(label:'QUALI', name:'Qualifying',  date:'May 29, 2026', time:'16:00', color: _yellow),
      RaceSession(label:'RACE',  name:'Race',        date:'May 31, 2026', time:'15:00', color: _red),
    ],
  ),
  RaceWeekend(
    round: 9, code: 'ES', name: 'Spanish Grand Prix',
    circuit: 'Circuit de Barcelona-Catalunya', city: 'Barcelona, Spain',
    dates: 'Jun 5-8', sprint: false, completed: false,
    sessions: [
      RaceSession(label:'FP',    name:'Practice 1',  date:'June 5, 2026', time:'13:30', color: _grey),
      RaceSession(label:'FP',    name:'Practice 2',  date:'June 5, 2026', time:'17:00', color: _grey),
      RaceSession(label:'FP',    name:'Practice 3',  date:'June 6, 2026', time:'12:30', color: _grey),
      RaceSession(label:'QUALI', name:'Qualifying',  date:'June 6, 2026', time:'16:00', color: _yellow),
      RaceSession(label:'RACE',  name:'Race',        date:'June 8, 2026', time:'15:00', color: _red),
    ],
  ),
  RaceWeekend(
    round: 10, code: 'AT', name: 'Austrian Grand Prix',
    circuit: 'Red Bull Ring', city: 'Spielberg, Austria',
    dates: 'Jun 19-22', sprint: false, completed: false,
    sessions: [
      RaceSession(label:'FP',    name:'Practice 1',  date:'June 19, 2026', time:'13:30', color: _grey),
      RaceSession(label:'FP',    name:'Practice 2',  date:'June 19, 2026', time:'17:00', color: _grey),
      RaceSession(label:'FP',    name:'Practice 3',  date:'June 20, 2026', time:'12:30', color: _grey),
      RaceSession(label:'QUALI', name:'Qualifying',  date:'June 20, 2026', time:'16:00', color: _yellow),
      RaceSession(label:'RACE',  name:'Race',        date:'June 22, 2026', time:'15:00', color: _red),
    ],
  ),
  RaceWeekend(
    round: 11, code: 'GB', name: 'British Grand Prix',
    circuit: 'Silverstone Circuit', city: 'Silverstone, UK',
    dates: 'Jul 3-6', sprint: true, completed: false,
    sessions: [
      RaceSession(label:'FP',    name:'Practice 1',       date:'July 3, 2026', time:'13:30', color: _grey),
      RaceSession(label:'SQ',    name:'Sprint Qualifying',date:'July 3, 2026', time:'17:30', color: _yellow),
      RaceSession(label:'SR',    name:'Sprint Race',      date:'July 4, 2026', time:'13:00', color: _red),
      RaceSession(label:'QUALI', name:'Qualifying',       date:'July 4, 2026', time:'17:00', color: _yellow),
      RaceSession(label:'RACE',  name:'Race',             date:'July 6, 2026', time:'15:00', color: _red),
    ],
  ),
  RaceWeekend(
    round: 12, code: 'BE', name: 'Belgian Grand Prix',
    circuit: 'Circuit de Spa-Francorchamps', city: 'Spa, Belgium',
    dates: 'Jul 17-20', sprint: false, completed: false,
    sessions: [
      RaceSession(label:'FP',    name:'Practice 1',  date:'July 17, 2026', time:'13:30', color: _grey),
      RaceSession(label:'FP',    name:'Practice 2',  date:'July 17, 2026', time:'17:00', color: _grey),
      RaceSession(label:'FP',    name:'Practice 3',  date:'July 18, 2026', time:'12:30', color: _grey),
      RaceSession(label:'QUALI', name:'Qualifying',  date:'July 18, 2026', time:'16:00', color: _yellow),
      RaceSession(label:'RACE',  name:'Race',        date:'July 20, 2026', time:'15:00', color: _red),
    ],
  ),
  RaceWeekend(
    round: 13, code: 'HU', name: 'Hungarian Grand Prix',
    circuit: 'Hungaroring', city: 'Budapest, Hungary',
    dates: 'Jul 31 - Aug 3', sprint: false, completed: false,
    sessions: [
      RaceSession(label:'FP',    name:'Practice 1',  date:'July 31, 2026',  time:'13:30', color: _grey),
      RaceSession(label:'FP',    name:'Practice 2',  date:'July 31, 2026',  time:'17:00', color: _grey),
      RaceSession(label:'FP',    name:'Practice 3',  date:'August 1, 2026', time:'12:30', color: _grey),
      RaceSession(label:'QUALI', name:'Qualifying',  date:'August 1, 2026', time:'16:00', color: _yellow),
      RaceSession(label:'RACE',  name:'Race',        date:'August 3, 2026', time:'15:00', color: _red),
    ],
  ),
  RaceWeekend(
    round: 14, code: 'NL', name: 'Dutch Grand Prix',
    circuit: 'Circuit Zandvoort', city: 'Zandvoort, Netherlands',
    dates: 'Aug 28-31', sprint: true, completed: false,
    sessions: [
      RaceSession(label:'FP',    name:'Practice 1',       date:'August 28, 2026', time:'12:30', color: _grey),
      RaceSession(label:'SQ',    name:'Sprint Qualifying',date:'August 28, 2026', time:'16:30', color: _yellow),
      RaceSession(label:'SR',    name:'Sprint Race',      date:'August 29, 2026', time:'12:00', color: _red),
      RaceSession(label:'QUALI', name:'Qualifying',       date:'August 29, 2026', time:'16:00', color: _yellow),
      RaceSession(label:'RACE',  name:'Race',             date:'August 31, 2026', time:'15:00', color: _red),
    ],
  ),
  RaceWeekend(
    round: 15, code: 'IT', name: 'Italian Grand Prix',
    circuit: 'Autodromo Nazionale Monza', city: 'Monza, Italy',
    dates: 'Sep 4-7', sprint: false, completed: false,
    sessions: [
      RaceSession(label:'FP',    name:'Practice 1',  date:'September 4, 2026', time:'13:30', color: _grey),
      RaceSession(label:'FP',    name:'Practice 2',  date:'September 4, 2026', time:'17:00', color: _grey),
      RaceSession(label:'FP',    name:'Practice 3',  date:'September 5, 2026', time:'12:30', color: _grey),
      RaceSession(label:'QUALI', name:'Qualifying',  date:'September 5, 2026', time:'16:00', color: _yellow),
      RaceSession(label:'RACE',  name:'Race',        date:'September 7, 2026', time:'15:00', color: _red),
    ],
  ),
  RaceWeekend(
    round: 16, code: 'ES', name: 'Madrid Grand Prix',
    circuit: 'IFEMA Madrid Circuit', city: 'Madrid, Spain',
    dates: 'Sep 11-14', sprint: false, completed: false,
    sessions: [
      RaceSession(label:'FP',    name:'Practice 1',  date:'September 11, 2026', time:'13:30', color: _grey),
      RaceSession(label:'FP',    name:'Practice 2',  date:'September 11, 2026', time:'17:00', color: _grey),
      RaceSession(label:'FP',    name:'Practice 3',  date:'September 12, 2026', time:'12:30', color: _grey),
      RaceSession(label:'QUALI', name:'Qualifying',  date:'September 12, 2026', time:'16:00', color: _yellow),
      RaceSession(label:'RACE',  name:'Race',        date:'September 14, 2026', time:'15:00', color: _red),
    ],
  ),
  RaceWeekend(
    round: 17, code: 'AZ', name: 'Azerbaijan Grand Prix',
    circuit: 'Baku City Circuit', city: 'Baku, Azerbaijan',
    dates: 'Sep 25-28', sprint: false, completed: false,
    sessions: [
      RaceSession(label:'FP',    name:'Practice 1',  date:'September 25, 2026', time:'13:30', color: _grey),
      RaceSession(label:'FP',    name:'Practice 2',  date:'September 25, 2026', time:'17:00', color: _grey),
      RaceSession(label:'FP',    name:'Practice 3',  date:'September 26, 2026', time:'12:30', color: _grey),
      RaceSession(label:'QUALI', name:'Qualifying',  date:'September 26, 2026', time:'16:00', color: _yellow),
      RaceSession(label:'RACE',  name:'Race',        date:'September 28, 2026', time:'14:00', color: _red),
    ],
  ),
  RaceWeekend(
    round: 18, code: 'SG', name: 'Singapore Grand Prix',
    circuit: 'Marina Bay Street Circuit', city: 'Singapore',
    dates: 'Oct 2-5', sprint: true, completed: false,
    sessions: [
      RaceSession(label:'FP',    name:'Practice 1',       date:'October 2, 2026', time:'17:30', color: _grey),
      RaceSession(label:'SQ',    name:'Sprint Qualifying',date:'October 2, 2026', time:'21:30', color: _yellow),
      RaceSession(label:'SR',    name:'Sprint Race',      date:'October 3, 2026', time:'17:00', color: _red),
      RaceSession(label:'QUALI', name:'Qualifying',       date:'October 3, 2026', time:'21:00', color: _yellow),
      RaceSession(label:'RACE',  name:'Race',             date:'October 5, 2026', time:'20:00', color: _red),
    ],
  ),
  RaceWeekend(
    round: 19, code: 'US', name: 'United States Grand Prix',
    circuit: 'Circuit of the Americas', city: 'Austin, USA',
    dates: 'Oct 23-26', sprint: false, completed: false,
    sessions: [
      RaceSession(label:'FP',    name:'Practice 1',  date:'October 23, 2026', time:'20:30', color: _grey),
      RaceSession(label:'FP',    name:'Practice 2',  date:'October 24, 2026', time:'00:00', color: _grey),
      RaceSession(label:'FP',    name:'Practice 3',  date:'October 24, 2026', time:'20:30', color: _grey),
      RaceSession(label:'QUALI', name:'Qualifying',  date:'October 25, 2026', time:'00:00', color: _yellow),
      RaceSession(label:'RACE',  name:'Race',        date:'October 26, 2026', time:'21:00', color: _red),
    ],
  ),
  RaceWeekend(
    round: 20, code: 'MX', name: 'Mexican Grand Prix',
    circuit: 'Autódromo Hermanos Rodríguez', city: 'Mexico City, Mexico',
    dates: 'Oct 30 - Nov 2', sprint: false, completed: false,
    sessions: [
      RaceSession(label:'FP',    name:'Practice 1',  date:'October 30, 2026',  time:'19:30', color: _grey),
      RaceSession(label:'FP',    name:'Practice 2',  date:'October 30, 2026',  time:'23:00', color: _grey),
      RaceSession(label:'FP',    name:'Practice 3',  date:'October 31, 2026',  time:'19:30', color: _grey),
      RaceSession(label:'QUALI', name:'Qualifying',  date:'October 31, 2026',  time:'23:00', color: _yellow),
      RaceSession(label:'RACE',  name:'Race',        date:'November 2, 2026',  time:'21:00', color: _red),
    ],
  ),
  RaceWeekend(
    round: 21, code: 'BR', name: 'São Paulo Grand Prix',
    circuit: 'Autódromo José Carlos Pace', city: 'São Paulo, Brazil',
    dates: 'Nov 6-9', sprint: false, completed: false,
    sessions: [
      RaceSession(label:'FP',    name:'Practice 1',  date:'November 6, 2026', time:'15:30', color: _grey),
      RaceSession(label:'FP',    name:'Practice 2',  date:'November 6, 2026', time:'19:00', color: _grey),
      RaceSession(label:'FP',    name:'Practice 3',  date:'November 7, 2026', time:'14:30', color: _grey),
      RaceSession(label:'QUALI', name:'Qualifying',  date:'November 7, 2026', time:'18:00', color: _yellow),
      RaceSession(label:'RACE',  name:'Race',        date:'November 9, 2026', time:'17:00', color: _red),
    ],
  ),
  RaceWeekend(
    round: 22, code: 'LV', name: 'Las Vegas Grand Prix',
    circuit: 'Las Vegas Strip Circuit', city: 'Las Vegas, USA',
    dates: 'Nov 19-22', sprint: false, completed: false,
    sessions: [
      RaceSession(label:'FP',    name:'Practice 1',  date:'November 19, 2026', time:'04:30', color: _grey),
      RaceSession(label:'FP',    name:'Practice 2',  date:'November 19, 2026', time:'08:00', color: _grey),
      RaceSession(label:'FP',    name:'Practice 3',  date:'November 20, 2026', time:'04:30', color: _grey),
      RaceSession(label:'QUALI', name:'Qualifying',  date:'November 20, 2026', time:'08:00', color: _yellow),
      RaceSession(label:'RACE',  name:'Race',        date:'November 22, 2026', time:'07:00', color: _red),
    ],
  ),
  RaceWeekend(
    round: 23, code: 'QA', name: 'Qatar Grand Prix',
    circuit: 'Lusail International Circuit', city: 'Lusail, Qatar',
    dates: 'Nov 27-30', sprint: false, completed: false,
    sessions: [
      RaceSession(label:'FP',    name:'Practice 1',  date:'November 27, 2026', time:'15:30', color: _grey),
      RaceSession(label:'FP',    name:'Practice 2',  date:'November 27, 2026', time:'19:00', color: _grey),
      RaceSession(label:'FP',    name:'Practice 3',  date:'November 28, 2026', time:'15:30', color: _grey),
      RaceSession(label:'QUALI', name:'Qualifying',  date:'November 28, 2026', time:'19:00', color: _yellow),
      RaceSession(label:'RACE',  name:'Race',        date:'November 30, 2026', time:'18:00', color: _red),
    ],
  ),
  RaceWeekend(
    round: 24, code: 'AE', name: 'Abu Dhabi Grand Prix',
    circuit: 'Yas Marina Circuit', city: 'Abu Dhabi, UAE',
    dates: 'Dec 4-7', sprint: false, completed: false,
    sessions: [
      RaceSession(label:'FP',    name:'Practice 1',  date:'December 4, 2026', time:'13:30', color: _grey),
      RaceSession(label:'FP',    name:'Practice 2',  date:'December 4, 2026', time:'17:00', color: _grey),
      RaceSession(label:'FP',    name:'Practice 3',  date:'December 5, 2026', time:'14:00', color: _grey),
      RaceSession(label:'QUALI', name:'Qualifying',  date:'December 5, 2026', time:'17:00', color: _yellow),
      RaceSession(label:'RACE',  name:'Race',        date:'December 7, 2026', time:'17:00', color: _red),
    ],
  ),
];

// ─────────────────────────────────────────────
//  REUSABLE DRAWER + PROFILE APPBAR WIDGET
// ─────────────────────────────────────────────

class _F1AppBar extends StatelessWidget implements PreferredSizeWidget {
  final BuildContext scaffoldContext;
  final double height;
  final Widget? leading;

  const _F1AppBar({
    required this.scaffoldContext,
    this.height = kToolbarHeight,
    this.leading,
  });

  @override
  Size get preferredSize => Size.fromHeight(height);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: const Color(0xFF0F0F0F),
      elevation: 0,
      leading: leading,
      title: GestureDetector(
        onTap: () => Navigator.pushNamedAndRemoveUntil(
            context, '/dashboard', (route) => false),
        child: Image.asset('assets/images/f1logos.png', height: 40),
      ),
      centerTitle: true,
      actions: [
        PopupMenuButton<String>(
          icon: const CircleAvatar(
            radius: 18,
            backgroundColor: Color(0xFFE10600),
            child: Icon(Icons.person, color: Colors.white, size: 22),
          ),
          offset: const Offset(0, 60),
          color: const Color(0xFF1C1C1E),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          onSelected: (value) {
            switch (value) {
              case 'View Profile':
                Navigator.push(context,
                    MaterialPageRoute(builder: (_) => const ProfileViewScreen()));
                break;
              case 'Edit Profile':
                Navigator.push(context,
                    MaterialPageRoute(builder: (_) => const EditProfileScreen()));
                break;
              case 'Settings':
                Navigator.push(context,
                    MaterialPageRoute(builder: (_) => const SettingsScreen()));
                break;
              case 'Sign Out':
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Signed out successfully'),
                    backgroundColor: Colors.redAccent,
                  ),
                );
                Navigator.pushReplacementNamed(context, '/login');
                break;
            }
          },
          itemBuilder: (context) => <PopupMenuEntry<String>>[
            PopupMenuItem<String>(
              enabled: false,
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 8.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    Text('zy',
                        style: TextStyle(
                            color: Colors.white,
                            fontSize: 16,
                            fontWeight: FontWeight.bold)),
                    SizedBox(height: 4),
                    Text('zy@test.com',
                        style: TextStyle(color: Colors.white70, fontSize: 13)),
                  ],
                ),
              ),
            ),
            const PopupMenuDivider(height: 1),
            PopupMenuItem<String>(
              value: 'View Profile',
              child: ListTile(
                leading: const Icon(Icons.visibility, color: Colors.red),
                title: const Text('View Profile',
                    style: TextStyle(color: Colors.red)),
              ),
            ),
            PopupMenuItem<String>(
              value: 'Edit Profile',
              child: ListTile(
                leading: const Icon(Icons.edit, color: Colors.red),
                title: const Text('Edit Profile',
                    style: TextStyle(color: Colors.red)),
              ),
            ),
            PopupMenuItem<String>(
              value: 'Settings',
              child: ListTile(
                leading: const Icon(Icons.settings, color: Colors.red),
                title: const Text('Settings',
                    style: TextStyle(color: Colors.red)),
              ),
            ),
            const PopupMenuDivider(height: 1),
            PopupMenuItem<String>(
              value: 'Sign Out',
              child: ListTile(
                leading: const Icon(Icons.logout, color: Color(0xFFE10600)),
                title: const Text('Sign Out',
                    style: TextStyle(
                        color: Color(0xFFE10600),
                        fontWeight: FontWeight.bold)),
              ),
            ),
          ],
        ),
        const SizedBox(width: 8),
      ],
    );
  }
}

Widget _buildDrawer(BuildContext context) {
  return Drawer(
    backgroundColor: const Color(0xFF0F0F0F),
    width: MediaQuery.of(context).size.width * 0.78,
    child: Column(
      children: [
        Container(
          width: double.infinity,
          padding: const EdgeInsets.fromLTRB(20, 60, 20, 24),
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xFFE10600), Color(0xFF8B0000)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
          child: const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('zy',
                  style: TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.bold)),
              SizedBox(height: 4),
              Text('zy@test.com',
                  style: TextStyle(color: Colors.white70, fontSize: 14)),
            ],
          ),
        ),
        Expanded(
          child: ListView(
            padding: EdgeInsets.zero,
            children: [
              ListTile(
                leading: const Icon(Icons.calendar_today, color: Colors.red),
                title: const Text('Schedule',
                    style: TextStyle(color: Colors.white)),
                onTap: () {
                  Navigator.pop(context);
                  Navigator.pushNamed(context, '/schedule');
                },
              ),
              ListTile(
                leading: const Icon(Icons.emoji_events, color: Colors.red),
                title: const Text('Results',
                    style: TextStyle(color: Colors.white)),
                onTap: () {
                  Navigator.pop(context);
                  Navigator.pushNamed(context, '/results');
                },
              ),
              ListTile(
                leading: const Icon(Icons.people, color: Colors.red),
                title: const Text('Drivers',
                    style: TextStyle(color: Colors.white)),
                onTap: () {
                  Navigator.pop(context);
                  Navigator.pushNamed(context, '/drivers');
                },
              ),
              ListTile(
                leading: const Icon(Icons.groups, color: Colors.red),
                title: const Text('Teams',
                    style: TextStyle(color: Colors.white)),
                onTap: () {
                  Navigator.pop(context);
                  Navigator.pushNamed(context, '/teams');
                },
              ),
              ListTile(
                leading: const Icon(Icons.emoji_events, color: Colors.yellow),
                title: const Text('Championship Prediction',
                    style: TextStyle(color: Colors.yellow)),
                onTap: () => Navigator.pop(context),
              ),
            ],
          ),
        ),
        Container(
          padding: const EdgeInsets.all(20),
          color: const Color(0xFF1C1C1E),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: const [
              _StatItem(number: '24', label: 'Races',     icon: Icons.event),
              _StatItem(number: '10', label: 'Race Wins', icon: Icons.emoji_events),
              _StatItem(number: '10', label: 'Teams',     icon: Icons.group),
            ],
          ),
        ),
      ],
    ),
  );
}

class _StatItem extends StatelessWidget {
  final String number;
  final String label;
  final IconData icon;
  const _StatItem({required this.number, required this.label, required this.icon});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Icon(icon, color: Colors.red),
        Text(number,
            style: const TextStyle(
                color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold)),
        Text(label, style: const TextStyle(color: Colors.white70, fontSize: 11)),
      ],
    );
  }
}

// ─────────────────────────────────────────────
//  SCHEDULE LIST SCREEN
// ─────────────────────────────────────────────

class ScheduleScreen extends StatelessWidget {
  ScheduleScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final completed = allRaces.where((r) => r.completed).toList();
    final upcoming  = allRaces.where((r) => !r.completed).toList();

    return Scaffold(
      backgroundColor: const Color(0xFF0F0F0F),
      appBar: _F1AppBar(
        scaffoldContext: context,
        leading: Builder(
          builder: (ctx) => IconButton(
            icon: const Icon(Icons.menu, color: Colors.white, size: 28),
            onPressed: () => Scaffold.of(ctx).openDrawer(),
          ),
        ),
      ),
      drawer: _buildDrawer(context),
      body: DefaultTabController(
        length: 3,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.0, vertical: 16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('2026 Race Calendar',
                      style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold)),
                  Text('24 Rounds • Formula 1 World Championship',
                      style: TextStyle(color: Colors.white70, fontSize: 14)),
                ],
              ),
            ),
            const TabBar(
              labelColor: Colors.white,
              unselectedLabelColor: Colors.white70,
              indicatorColor: Color(0xFFE10600),
              tabs: [Tab(text: 'All'), Tab(text: 'Completed'), Tab(text: 'Upcoming')],
            ),
            Expanded(
              child: TabBarView(
                children: [
                  _buildList(context, allRaces),
                  _buildList(context, completed),
                  _buildList(context, upcoming),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildList(BuildContext context, List<RaceWeekend> list) {
    return ListView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
      itemCount: list.length,
      itemBuilder: (context, index) {
        final race = list[index];
        return GestureDetector(
          onTap: () => Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => RaceDetailScreen(race: race)),
          ),
          child: Card(
            color: const Color(0xFF1C1C1E),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            margin: const EdgeInsets.only(bottom: 8.0),
            child: Padding(
              padding: const EdgeInsets.all(12.0),
              child: Row(
                children: [
                  CircleAvatar(
                    radius: 20,
                    backgroundColor: const Color(0xFFE10600),
                    child: Text('R${race.round}',
                        style: const TextStyle(color: Colors.white, fontSize: 13, fontWeight: FontWeight.bold)),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Flexible(
                              child: Text('${race.code}  ${race.name}',
                                  style: const TextStyle(
                                      color: Colors.white, fontSize: 15, fontWeight: FontWeight.bold),
                                  overflow: TextOverflow.ellipsis),
                            ),
                            if (race.sprint)
                              const Padding(
                                padding: EdgeInsets.only(left: 6.0),
                                child: Row(children: [
                                  Icon(Icons.bolt, color: Colors.yellow, size: 15),
                                  Text('Sprint',
                                      style: TextStyle(
                                          color: Colors.yellow, fontSize: 13, fontWeight: FontWeight.bold)),
                                ]),
                              ),
                          ],
                        ),
                        Text(race.circuit, style: const TextStyle(color: Colors.white70, fontSize: 13)),
                        Text(race.dates,   style: const TextStyle(color: Colors.white70, fontSize: 13)),
                      ],
                    ),
                  ),
                  if (race.completed)
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                      decoration: BoxDecoration(
                        color: Colors.green.withValues(alpha: 0.2),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: const Text('Finished',
                          style: TextStyle(
                              color: Colors.green, fontWeight: FontWeight.bold, fontSize: 12)),
                    ),
                  const SizedBox(width: 4),
                  const Icon(Icons.chevron_right, color: Colors.white70),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

// ─────────────────────────────────────────────
//  RACE DETAIL SCREEN
// ─────────────────────────────────────────────

class RaceDetailScreen extends StatelessWidget {
  final RaceWeekend race;
  const RaceDetailScreen({super.key, required this.race});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0F0F0F),
      appBar: _F1AppBar(
        scaffoldContext: context,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      drawer: _buildDrawer(context),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Race header
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text(
                  race.code,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 52,
                    fontWeight: FontWeight.w900,
                    letterSpacing: 2,
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'ROUND ${race.round}',
                        style: const TextStyle(
                          color: Color(0xFFE10600),
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                          letterSpacing: 1.5,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(race.name,
                          style: const TextStyle(
                              color: Colors.white, fontSize: 19, fontWeight: FontWeight.bold)),
                      const SizedBox(height: 3),
                      Text(race.circuit,
                          style: const TextStyle(color: Colors.white70, fontSize: 13)),
                      Text(race.city,
                          style: const TextStyle(color: Colors.white38, fontSize: 12)),
                    ],
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 12),
          const Divider(color: Colors.white12, thickness: 1),

          // Section label
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
            child: Row(
              children: const [
                Icon(Icons.access_time, color: Color(0xFFE10600), size: 18),
                SizedBox(width: 8),
                Text(
                  'SESSION SCHEDULE',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 13,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 1.4,
                  ),
                ),
              ],
            ),
          ),

          // Sessions
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              itemCount: race.sessions.length,
              itemBuilder: (context, i) {
                final s = race.sessions[i];
                final bool isRace = s.label == 'RACE';
                return Container(
                  margin: const EdgeInsets.only(bottom: 10),
                  decoration: BoxDecoration(
                    color: const Color(0xFF1C1C1E),
                    borderRadius: BorderRadius.circular(12),
                    border: isRace
                        ? Border.all(
                        color: const Color(0xFFE10600).withValues(alpha: 0.4),
                        width: 1.2)
                        : null,
                  ),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
                    child: Row(
                      children: [
                        // Badge
                        Container(
                          width: 54,
                          height: 54,
                          decoration: BoxDecoration(
                            color: s.color.withValues(alpha: 0.15),
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(
                                color: s.color.withValues(alpha: 0.5), width: 1.2),
                          ),
                          alignment: Alignment.center,
                          child: Text(
                            s.label,
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              color: s.color,
                              fontSize: s.label.length > 3 ? 9 : 11,
                              fontWeight: FontWeight.bold,
                              letterSpacing: 0.5,
                            ),
                          ),
                        ),
                        const SizedBox(width: 14),
                        // Info
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(s.name,
                                  style: const TextStyle(
                                      color: Colors.white,
                                      fontSize: 16,
                                      fontWeight: FontWeight.w600)),
                              const SizedBox(height: 2),
                              Text(s.date,
                                  style: const TextStyle(
                                      color: Colors.white60, fontSize: 13)),
                              Row(children: [
                                const Icon(Icons.access_time,
                                    color: Colors.white38, size: 13),
                                const SizedBox(width: 4),
                                Text(s.time,
                                    style: const TextStyle(
                                        color: Colors.white38, fontSize: 13)),
                              ]),
                            ],
                          ),
                        ),
                        // Flag on completed race row
                        if (isRace && race.completed)
                          const Icon(Icons.flag, color: Color(0xFFE10600), size: 22),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),

          // View Race Results button (completed only)
          if (race.completed)
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
              child: SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFE10600),
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12)),
                  ),
                  onPressed: () {
                    final result = allResults.firstWhere(
                          (r) => r.round == race.round,
                      orElse: () => allResults.first,
                    );
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => RaceResultDetailScreen(result: result),
                      ),
                    );
                  },
                  icon: const Icon(Icons.flag, size: 18),
                  label: const Text('View Race Results',
                      style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                ),
              ),
            ),
        ],
      ),
    );
  }
}