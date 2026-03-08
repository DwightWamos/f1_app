import 'package:flutter/material.dart';

import '../profile_button/profile_view_screen.dart';
import '../profile_button/edit_profile_screen.dart';
import '../profile_button/settings_screen.dart';
import '../screens/login_screen.dart';
import '../burger_button/schedule_race_screen.dart'; // ✅ FIXED: was '../screens/schedule_screen.dart'

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  final ScrollController _scrollController = ScrollController();

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  Color _getTeamColor(String team) {
    switch (team.toLowerCase()) {
      case 'mercedes':
        return Colors.teal;
      case 'ferrari':
        return Colors.red;
      case 'mclaren':
        return Colors.orange;
      case 'red bull racing':
        return Colors.blue;
      case 'haas f1 team':
        return Colors.white;
      default:
        return Colors.grey;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0F0F0F),
      appBar: AppBar(
        backgroundColor: const Color(0xFF0F0F0F),
        elevation: 0,
        leading: Builder(
          builder: (context) => IconButton(
            icon: const Icon(Icons.menu, color: Colors.white, size: 28),
            onPressed: () {
              Scaffold.of(context).openDrawer();
            },
          ),
        ),
        title: GestureDetector(
          onTap: () {
            _scrollController.animateTo(
              0,
              duration: const Duration(milliseconds: 400),
              curve: Curves.easeOut,
            );
          },
          child: Image.asset(
            'assets/images/f1logos.png',
            height: 40,
          ),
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
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const ProfileViewScreen()),
                  );
                  break;
                case 'Edit Profile':
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const EditProfileScreen()),
                  );
                  break;
                case 'Settings':
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const SettingsScreen()),
                  );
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
                      Text(
                        'zy',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 4),
                      Text(
                        'zy@test.com',
                        style: TextStyle(
                          color: Colors.white70,
                          fontSize: 13,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const PopupMenuDivider(height: 1),
              PopupMenuItem<String>(
                value: 'View Profile',
                child: ListTile(
                  leading: Icon(Icons.visibility, color: Colors.red),
                  title: const Text('View Profile', style: TextStyle(color: Colors.red)),
                ),
              ),
              PopupMenuItem<String>(
                value: 'Edit Profile',
                child: ListTile(
                  leading: Icon(Icons.edit, color: Colors.red),
                  title: const Text('Edit Profile', style: TextStyle(color: Colors.red)),
                ),
              ),
              PopupMenuItem<String>(
                value: 'Settings',
                child: ListTile(
                  leading: Icon(Icons.settings, color: Colors.red),
                  title: const Text('Settings', style: TextStyle(color: Colors.red)),
                ),
              ),
              const PopupMenuDivider(height: 1),
              PopupMenuItem<String>(
                value: 'Sign Out',
                child: ListTile(
                  leading: const Icon(Icons.logout, color: Color(0xFFE10600)),
                  title: const Text(
                    'Sign Out',
                    style: TextStyle(
                      color: Color(0xFFE10600),
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(width: 8),
        ],
      ),
      drawer: Drawer(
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
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'zy',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 4),
                  const Text(
                    'zy@test.com',
                    style: TextStyle(
                      color: Colors.white70,
                      fontSize: 14,
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: ListView(
                padding: EdgeInsets.zero,
                children: [
                  _MenuTile(
                    icon: Icons.calendar_today,
                    title: 'Schedule',
                    iconColor: Colors.red,
                    onTap: () {
                      Navigator.pop(context);
                      Navigator.pushNamed(context, '/schedule'); // ✅ Routes to ScheduleScreen in burger_button
                    },
                  ),
                  _MenuTile(
                    icon: Icons.emoji_events,
                    title: 'Results',
                    iconColor: Colors.red,
                    onTap: () {
                      Navigator.pop(context);
                      Navigator.pushNamed(context, '/results');
                    },
                  ),
                  _MenuTile(
                    icon: Icons.people,
                    title: 'Drivers',
                    iconColor: Colors.red,
                    onTap: () {
                      Navigator.pop(context);
                      Navigator.pushNamed(context, '/drivers');
                    },
                  ),
                  _MenuTile(
                    icon: Icons.groups,
                    title: 'Teams',
                    iconColor: Colors.red,
                    onTap: () {
                      Navigator.pop(context);
                      Navigator.pushNamed(context, '/teams');
                    },
                  ),
                  _MenuTile(
                    icon: Icons.emoji_events,
                    title: 'Championship Prediction',
                    textColor: Colors.yellow,
                    iconColor: Colors.yellow,
                    onTap: () {
                      Navigator.pop(context);
                    },
                  ),
                ],
              ),
            ),
            Container(
              padding: const EdgeInsets.all(20),
              color: const Color(0xFF1C1C1E),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _StatItem(number: '24', label: 'Races', icon: Icons.event),
                  _StatItem(number: '10', label: 'Race Wins Norris', icon: Icons.emoji_events),
                  _StatItem(number: '10', label: 'Teams', icon: Icons.group),
                ],
              ),
            ),
          ],
        ),
      ),
      body: SingleChildScrollView(
        controller: _scrollController,
        padding: const EdgeInsets.symmetric(horizontal: 16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 16),

            // 2025 Champion Banner
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFFE10600), Color(0xFF8B0000)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    '2025 SEASON COMPLETE',
                    style: TextStyle(color: Colors.white70, fontSize: 14, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    '2025 WORLD CHAMPION',
                    style: TextStyle(color: Colors.white, fontSize: 26, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      const Icon(Icons.emoji_events, color: Colors.orangeAccent, size: 48),
                      const SizedBox(width: 16),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: const [
                          Text(
                            'Lando Norris',
                            style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold),
                          ),
                          Text(
                            '423 pts • McLaren',
                            style: TextStyle(color: Colors.white70, fontSize: 16),
                          ),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  const Text(
                    'Secured maiden title in Abu Dhabi finale',
                    style: TextStyle(color: Colors.white70, fontSize: 14),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 32),

            // Driver Standings
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'DRIVER STANDINGS',
                  style: TextStyle(color: Color(0xFFE10600), fontSize: 20, fontWeight: FontWeight.bold),
                ),
                TextButton(
                  onPressed: () {},
                  child: const Text('Full Standings >', style: TextStyle(color: Color(0xFFE10600))),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Container(
              decoration: BoxDecoration(
                color: const Color(0xFF1C1C1E),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                children: const [
                  // _DriverRow(1, 'George Russell', 'Mercedes', '🇬🇧', 25, 'Mercedes'),
                  // Divider(height: 1, color: Colors.white12),
                  // _DriverRow(2, 'Kimi Antonelli', 'Mercedes', '🇮🇹', 18, 'Mercedes'),
                  // Divider(height: 1, color: Colors.white12),
                  // _DriverRow(3, 'Charles Leclerc', 'Ferrari', '🇲🇨', 15, 'Ferrari'),
                  // Divider(height: 1, color: Colors.white12),
                  // _DriverRow(4, 'Lewis Hamilton', 'Ferrari', '🇬🇧', 12, 'Ferrari'),
                  // Divider(height: 1, color: Colors.white12),
                  // _DriverRow(5, 'Lando Norris', 'McLaren', '🇬🇧', 10, 'McLaren'),
                  // Divider(height: 1, color: Colors.white12),
                  // _DriverRow(6, 'Max Verstappen', 'Red Bull Racing', '🇳🇱', 8, 'Red Bull Racing'),
                ],
              ),
            ),
            const SizedBox(height: 32),

            // Constructor Standings
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'CONSTRUCTOR STANDINGS',
                  style: TextStyle(color: Color(0xFFE10600), fontSize: 20, fontWeight: FontWeight.bold),
                ),
                TextButton(
                  onPressed: () {},
                  child: const Text('Full Standings >', style: TextStyle(color: Color(0xFFE10600))),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Container(
              decoration: BoxDecoration(
                color: const Color(0xFF1C1C1E),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                children: const [
                  // _ConstructorRow(1, 'Mercedes', 43),
                  // Divider(height: 1, color: Colors.white12),
                  // _ConstructorRow(2, 'Ferrari', 27),
                  // Divider(height: 1, color: Colors.white12),
                  // _ConstructorRow(3, 'McLaren', 10),
                  // Divider(height: 1, color: Colors.white12),
                  // _ConstructorRow(4, 'Red Bull Racing', 8),
                  // Divider(height: 1, color: Colors.white12),
                  // _ConstructorRow(5, 'Haas F1 Team', 6),
                ],
              ),
            ),
            const SizedBox(height: 40),

            // Latest News placeholder
            const Text(
              'LATEST NEWS',
              style: TextStyle(color: Color(0xFFE10600), fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            const Center(
              child: Padding(
                padding: EdgeInsets.all(32.0),
                child: Text(
                  'News section coming soon...',
                  style: TextStyle(color: Colors.white54, fontSize: 16),
                ),
              ),
            ),

            const SizedBox(height: 60),
          ],
        ),
      ),
    );
  }

  Widget _DriverRow(int pos, String name, String team, String flag, int pts, String teamForColor) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
      child: Row(
        children: [
          SizedBox(
            width: 36,
            child: Text(
              '$pos',
              style: const TextStyle(
                color: Colors.white,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          const SizedBox(width: 12),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                name,
                style: const TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.w600),
              ),
              Row(
                children: [
                  Text(flag, style: const TextStyle(fontSize: 14)),
                  const SizedBox(width: 6),
                  Text(
                    team,
                    style: const TextStyle(
                      color: Colors.white70,
                      fontSize: 13,
                    ),
                  ),
                ],
              ),
            ],
          ),
          const Spacer(),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: _getTeamColor(teamForColor).withOpacity(0.2),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              '$pts pts',
              style: TextStyle(
                color: _getTeamColor(teamForColor),
                fontWeight: FontWeight.bold,
                fontSize: 15,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _ConstructorRow(int pos, String team, int pts) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 16),
      child: Row(
        children: [
          SizedBox(
            width: 36,
            child: Text(
              '$pos',
              style: const TextStyle(
                color: Colors.white,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              team,
              style: const TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.w600),
            ),
          ),
          Text(
            '$pts pts',
            style: const TextStyle(
              color: Colors.white,
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  Widget _MenuTile({required IconData icon, required String title, Color textColor = Colors.white, Color iconColor = Colors.white70, required VoidCallback onTap}) {
    return ListTile(
      leading: Icon(icon, color: iconColor),
      title: Text(title, style: TextStyle(color: textColor)),
      onTap: onTap,
    );
  }

  Widget _StatItem({required String number, required String label, required IconData icon}) {
    return Column(
      children: [
        Icon(icon, color: Colors.red),
        Text(number, style: const TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold)),
        Text(label, style: const TextStyle(color: Colors.white70)),
      ],
    );
  }
}